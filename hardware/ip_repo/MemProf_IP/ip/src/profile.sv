`include "rggen_rtl_pkg.sv"

module profile #(
    // Parameters of Axi Slave Bus Interface config_axi
    parameter integer C_CONFIG_AXI_DATA_WIDTH	        = 32,
    parameter integer C_CONFIG_AXI_ADDR_WIDTH	        = 3,
    // Parameter of the CPU Cluster Cache 
    parameter int unsigned NUM_SETS                     = 1024,
    parameter int unsigned CACHE_LINE_SIZE_BYTES        = 64,
    // Parameter of Profiler Sampling
    parameter int unsigned FPGA_CLK_HZ                  = 150000000,
    parameter int unsigned SAMPLING_HZ                  = 1,
    parameter int unsigned COUNTER_SIZE_BITS            = 32,
    parameter int unsigned DATA_BETWEEN_IRQ_BYTES       = 65536,
    parameter int unsigned NUM_IRQ_BEFORE_LOOP          = 4,
    // Interrupt Signaling Parameters 
    parameter int unsigned GIC_PULSE_TICKS              = 4,
    parameter int unsigned GIC_FREQ_HZ                  = 100000000,
    // BRAM Parameters
    parameter int unsigned NUM_BANKS                    = 2
) (
    input   logic                                       s01_axi_aclk,
    input   logic                                       s01_axi_aresetn,

    // Framework IP Interface - Instruction
    input   logic                                       instr_ready_i, 
    output  logic                                       instr_valid_o,
    output  logic                              [63 : 0] instr_o,   
    // Framework IP Interface - Data
    input   logic                                       data_ready_i, 
    output  logic                                       data_valid_o,
    output  logic                            [1023 : 0] data_o,

    // Framework IP Interface - Response
    output  logic                                       resp_ready_o, 
    input   logic                                       resp_valid_i,
    input   logic                            [1033 : 0] resp_i,

    // Framework IP Interface - Snoop
    // Request
    input   logic                                       snp_usr_req_valid_i, 
    output  logic                                       snp_usr_req_ready_o,
    input   logic                              [54 : 0] snp_usr_req_i,             
    // Response
    output  logic                                       snp_usr_resp_valid_o, 
    input   logic                                       snp_usr_resp_ready_i,
    output  logic                             [523 : 0] snp_usr_resp_o,

    // Interrupt Signal,
    (* X_INTERFACE_INFO = "xilinx.com:signal:interrupt:1.0 irq_o INTERRUPT" *)
    (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME irq_o, SENSITIVITY EDGE_RISING, PortWidth 1" *)
    output  logic                                       irq_o,

    // Debug Signals
    output logic                                [3 : 0] write_state_o,
    output logic                                        latch_state_o,
    output logic                                        en_o,
    output logic               [$clog2(NUM_SETS)-1 : 0] set_o,
    output logic              [$clog2(NUM_BANKS)-1 : 0] active_bank,
    output logic                               [31 : 0] delay_cycles_o,         

    // Configuration Port
    input  wire          [C_CONFIG_AXI_ADDR_WIDTH-1 : 0] s01_axi_awaddr,
    input  wire                                  [2 : 0] s01_axi_awprot,
    input  wire                                          s01_axi_awvalid,
    output wire                                          s01_axi_awready,
    input  wire          [C_CONFIG_AXI_DATA_WIDTH-1 : 0] s01_axi_wdata,
    input  wire      [(C_CONFIG_AXI_DATA_WIDTH/8)-1 : 0] s01_axi_wstrb,
    input  wire                                          s01_axi_wvalid,
    output wire                                          s01_axi_wready,
    output wire                                  [1 : 0] s01_axi_bresp,
    output wire                                          s01_axi_bvalid,
    input  wire                                          s01_axi_bready,
    input  wire          [C_CONFIG_AXI_ADDR_WIDTH-1 : 0] s01_axi_araddr,
    input  wire                                  [2 : 0] s01_axi_arprot,
    input  wire                                          s01_axi_arvalid,
    output wire                                          s01_axi_arready,
    output wire          [C_CONFIG_AXI_DATA_WIDTH-1 : 0] s01_axi_rdata,
    output wire                                  [1 : 0] s01_axi_rresp,
    output wire                                          s01_axi_rvalid,
    input  wire                                          s01_axi_rready
);

    localparam int unsigned BRAM_DEPTH                   = NUM_SETS*NUM_BANKS;
    localparam int unsigned BRAM_ADDR_BITS               = $clog2(BRAM_DEPTH);

    logic [6:0] id;     
    logic clr, latch_clear;
    //logic [$clog2(NUM_BANKS)-1:0] active_bank; 
    logic used;   

    // Port A
    logic                            bram_a_en;
    logic                            bram_a_we;
    logic [BRAM_ADDR_BITS-1:0]       bram_a_addr;
    logic [COUNTER_SIZE_BITS-1:0]    bram_a_wdata;
    logic [COUNTER_SIZE_BITS-1:0]    bram_a_rdata;

    // Port B
    logic                            bram_b_en;
    logic                            bram_b_we;
    logic [BRAM_ADDR_BITS-1:0]       bram_b_addr;
    logic [COUNTER_SIZE_BITS-1:0]    bram_b_wdata;
    logic [COUNTER_SIZE_BITS-1:0]    bram_b_rdata;

    logic                            bram_b1_en;
    logic                            bram_b1_we;
    logic [BRAM_ADDR_BITS-1:0]       bram_b1_addr;
    logic [COUNTER_SIZE_BITS-1:0]    bram_b1_wdata;
    logic [COUNTER_SIZE_BITS-1:0]    bram_b1_rdata;
    
    logic                            bram_b2_en;
    logic                            bram_b2_we;
    logic [BRAM_ADDR_BITS-1:0]       bram_b2_addr;
    logic [COUNTER_SIZE_BITS-1:0]    bram_b2_wdata;
    logic [COUNTER_SIZE_BITS-1:0]    bram_b2_rdata;

    //******************************* PROFILER *******************************//    

    write_set #(
        .NUM_SETS(NUM_SETS),
        .FPGA_CLK_HZ(FPGA_CLK_HZ),
        .SAMPLING_HZ(SAMPLING_HZ),
        .COUNTER_SIZE_BITS(COUNTER_SIZE_BITS),
        .GIC_PULSE_TICKS(GIC_PULSE_TICKS),
        .GIC_FREQ_HZ(GIC_FREQ_HZ),
        .DATA_BETWEEN_IRQ_BYTES(DATA_BETWEEN_IRQ_BYTES),
        .NUM_IRQ_BEFORE_LOOP(NUM_IRQ_BEFORE_LOOP),
        .NUM_BANKS(NUM_BANKS),
        .BRAM_ADDR_BITS(BRAM_ADDR_BITS)
    ) write_set_i (
        .clk_i(s01_axi_aclk),
        .rst_ni(s01_axi_aresetn),
        // Enable Set Writing
        .en_i(en_o),
        // Framework IP Interface - Instruction
        .instr_ready_i, 
        .instr_valid_o,
        .instr_o,   
        // Framework IP Interface - Data
        .data_ready_i, 
        .data_valid_o,
        .data_o,
        // Framework IP Interface - Response
        .resp_ready_o, 
        .resp_valid_i,
        .resp_i,
        // BRAM Port Access
        .bram_en_o(bram_b1_en),
        .bram_we_o(bram_b1_we),
        .bram_addr_o(bram_b1_addr),
        .bram_wdata_o(bram_b1_wdata),
        .bram_rdata_i(bram_b1_rdata),
        // Clear Latch Signal
        .latch_clear_o(latch_clear),
        // Interrupt Signal
        .irq_o(irq_o),
        // Sniff ID
        .latch_id_o(id),
        // BRAM Port In-Use (High Priority Definition)
        .used_o(used),
        // Active Bank
        .active_bank_i(active_bank),
        .state_o(write_state_o),
        .delay_cycles_o           
    );

    latch_set #(
        .NUM_SETS(NUM_SETS),
        .CACHE_LINE_SIZE_BYTES(CACHE_LINE_SIZE_BYTES),
        .COUNTER_SIZE_BITS(COUNTER_SIZE_BITS),
        .BRAM_ADDR_BITS(BRAM_ADDR_BITS),
        .NUM_BANKS(NUM_BANKS)
    ) latch_set_i (
        .clk_i(s01_axi_aclk),
        .rst_ni(s01_axi_aresetn),
        // Enable Set Latching
        .en_i(en_o),
        // Framework IP Interface - Snoop
        // Request
        .req_valid_i(snp_usr_req_valid_i), 
        .req_ready_o(snp_usr_req_ready_o),
        .req_i(snp_usr_req_i),             
        // Response
        .resp_valid_o(snp_usr_resp_valid_o), 
        .resp_ready_i(snp_usr_resp_ready_i),
        .resp_o(snp_usr_resp_o),
        // BRAM Port Access
        .bram_en_o(bram_a_en),
        .bram_we_o(bram_a_we),
        .bram_addr_o(bram_a_addr),
        .bram_wdata_o(bram_a_wdata),
        .bram_rdata_i(bram_a_rdata),
        // Sniff ID
        .latch_id_i(id),
        // Active Bank
        .active_bank_i(active_bank),
        // Debug Signals
        .state_o(latch_state_o),
        .set_o   
    );

    clear_set #(
        .NUM_SETS(NUM_SETS),
        .CACHE_LINE_SIZE_BYTES(CACHE_LINE_SIZE_BYTES),
        .COUNTER_SIZE_BITS(COUNTER_SIZE_BITS),
        .BRAM_ADDR_BITS(BRAM_ADDR_BITS),
        .NUM_BANKS(NUM_BANKS)
    ) clear_set_i (
        .clk_i(s01_axi_aclk),
        .rst_ni(s01_axi_aresetn),

        // BRAM Port Access
        .bram_en_o(bram_b2_en),
        .bram_we_o(bram_b2_we),
        .bram_addr_o(bram_b2_addr),
        .bram_wdata_o(bram_b2_wdata),
        .bram_rdata_i(bram_b2_rdata),

        // Clear Signal and Clear Buffer functionality
        .clear_i(clr),
        .clr_irq_i(latch_clear),

        // Active Bank to Latch Set
        .active_bank_o(active_bank),

        // BRAM Port In-Use (Low Priority Definition)
        .used_i(used)
    );

    port_mux #(
        .COUNTER_SIZE_BITS(COUNTER_SIZE_BITS),
        .BRAM_ADDR_BITS(BRAM_ADDR_BITS)
    ) port_mux_i (
        // Slave Port 1
        .bram_b1_en,
        .bram_b1_we,
        .bram_b1_addr,
        .bram_b1_wdata,
        .bram_b1_rdata,
        // Slave Port 2
        .bram_b2_en,
        .bram_b2_we,
        .bram_b2_addr,
        .bram_b2_wdata,
        .bram_b2_rdata,
        // Master Port
        .bram_b_en,
        .bram_b_we,
        .bram_b_addr,
        .bram_b_wdata,
        .bram_b_rdata,
        // Select Signal
        .sel_i(~used)
    );

    //**************************** REGISTER FILE ***************************// 

    // AXI-Lite Interface
    rggen_axi4lite_if           config_port();

    axi4lite_composer #(
        .ADDRESS_WIDTH(C_CONFIG_AXI_ADDR_WIDTH),
        .DATA_WIDTH(C_CONFIG_AXI_DATA_WIDTH),
        .prot_t(axi_pkg::prot_t),
        .resp_t(axi_pkg::resp_t)
    ) i_axi4lite_composer ( 
        // Input - Interface Decomposed
        .awaddr     (s01_axi_awaddr  ),
        .awprot     (s01_axi_awprot  ),
        .awvalid    (s01_axi_awvalid ),
        .awready    (s01_axi_awready ),
        .wdata      (s01_axi_wdata   ),
        .wstrb      (s01_axi_wstrb   ),
        .wvalid     (s01_axi_wvalid  ),
        .wready     (s01_axi_wready  ),
        .bresp      (s01_axi_bresp   ),
        .bvalid     (s01_axi_bvalid  ),
        .bready     (s01_axi_bready  ),
        .araddr     (s01_axi_araddr  ),
        .arprot     (s01_axi_arprot  ),
        .arvalid    (s01_axi_arvalid ),
        .arready    (s01_axi_arready ),
        .rdata      (s01_axi_rdata   ),
        .rresp      (s01_axi_rresp   ),
        .rvalid     (s01_axi_rvalid  ),
        .rready     (s01_axi_rready  ),
        
        // Output - Interface Composed
        .mif        (config_port.master )
    );

    register_file #(
        .ADDRESS_WIDTH(C_CONFIG_AXI_ADDR_WIDTH)   
    ) i_register_file (
        .i_clk(s01_axi_aclk),
        .i_rst_n(s01_axi_aresetn),
        .axi4lite_if(config_port.slave),
        .o_control_EN(en_o),
        .o_control_CLR(clr)
    ); 
    
    //************************** BRAM Counters *************************// 

    bram_counters #(
    .COUNTER_SIZE_BITS(COUNTER_SIZE_BITS),
    .NUM_SETS(NUM_SETS),
    .NUM_BANKS(NUM_BANKS),
    .BRAM_DEPTH(BRAM_DEPTH),
    .BRAM_ADDR_BITS(BRAM_ADDR_BITS)
    ) bram_counters_i (
        // Global Signals
        .clk_i(s01_axi_aclk),
        .rst_ni(s01_axi_aresetn),  
        // Port A
        .bram_a_en_i(bram_a_en),
        .bram_a_we_i(bram_a_we),
        .bram_a_addr_i(bram_a_addr),
        .bram_a_wdata_i(bram_a_wdata),
        .bram_a_rdata_o(bram_a_rdata),
        // Port B
        .bram_b_en_i(bram_b_en),
        .bram_b_we_i(bram_b_we),
        .bram_b_addr_i(bram_b_addr),
        .bram_b_wdata_i(bram_b_wdata),
        .bram_b_rdata_o(bram_b_rdata)
    );

endmodule