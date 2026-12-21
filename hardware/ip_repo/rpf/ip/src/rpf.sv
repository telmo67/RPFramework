// `timescale 1 ns / 1 ps
`include "rpf_pkg.sv"
`include "rpf_mi_pkg.sv"
`include "rpf_ci_pkg.sv"
`include "rpf_mvc_pkg.sv"
`include "ace_pkg.sv"
`include "rpf_snp_pkg.sv"
`include "rggen_rtl_pkg.sv"
`include "isa_pkg.sv"
`include "snp_monitor_pkg.sv"
`include "rpf_rf_if.sv"
`include "rpf_axi_if.sv"
`include "rpf_ace_if.sv"
`include "rpf_ci_ru_if.sv"
`include "rpf_ci_wu_if.sv"
`include "rpf_ci_su_if.sv"
`include "rpf_snp_if.sv"
`include "pulp.svh"

module rpf #(
    // Paremeters of ACE Interface
    parameter integer C_ACE_ADDR_WIDTH	            = 44,
    parameter integer C_ACE_DATA_WIDTH              = 128,
    parameter integer C_ACE_ACSNOOP_WIDTH           = 4,
    // Parameters of Axi Slave Bus Interface M00_AXI
    parameter integer C_M01_AXI_ID_WIDTH      = 16,
    parameter integer C_M01_AXI_BURST_LEN     = 4,
    parameter integer C_M01_AXI_ADDR_WIDTH    = 40,
    parameter integer C_M01_AXI_DATA_WIDTH    = 128,
    parameter integer C_M01_AXI_AWUSER_WIDTH  = 1,
    parameter integer C_M01_AXI_ARUSER_WIDTH  = 1,
    parameter integer C_M01_AXI_WUSER_WIDTH   = 1,
    parameter integer C_M01_AXI_RUSER_WIDTH   = 1,
    parameter integer C_M01_AXI_BUSER_WIDTH   = 1,
    // Parameters of Axi Slave Bus Interface config_AXI
    parameter integer C_CONFIG_AXI_DATA_WIDTH	    = 32,
    parameter integer C_CONFIG_AXI_ADDR_WIDTH	    = 9,
    // Parameters to configure Watchpoint Table
    parameter integer NUM_ENTRIES                   = 8,
    // FIFO depth
    parameter integer FIFO_DEPTH                    = 4
)	(
    input  logic                                         clk_i,
    input  logic                                         rst_ni,
    // ACE 
    input  wire                   [C_ACE_ADDR_WIDTH-1:0] ace_acaddr,
    input  wire                                    [2:0] ace_acprot,
    output wire                                          ace_acready,
    input  wire                [C_ACE_ACSNOOP_WIDTH-1:0] ace_acsnoop,
    input  wire                                          ace_acvalid,
    input  wire                                          ace_crready,
    output wire                                    [4:0] ace_crresp,
    output wire                                          ace_crvalid,
    output wire                   [C_ACE_DATA_WIDTH-1:0] ace_cddata,
    output wire                                          ace_cdlast,
    input  wire                                          ace_cdready,
    output wire                                          ace_cdvalid,
    output wire                   [C_ACE_ADDR_WIDTH-1:0] ace_araddr,
    output wire                                    [1:0] ace_arbar,
    output wire                                    [1:0] ace_arburst,
    output wire                                    [3:0] ace_arcache,
    output wire                                    [1:0] ace_ardomain,
    output wire                                    [5:0] ace_arid,
    output wire                                    [7:0] ace_arlen,
    output wire                                          ace_arlock,
    output wire                                    [2:0] ace_arprot,
    output wire                                    [3:0] ace_arqos,
    input  wire                                          ace_arready,
    output wire                                    [3:0] ace_arregion,
    output wire                                    [2:0] ace_arsize,
    output wire                                    [3:0] ace_arsnoop,
    output wire                                          ace_aruser,
    output wire                                          ace_arvalid,
    output wire                   [C_ACE_ADDR_WIDTH-1:0] ace_awaddr,
    output wire                                    [1:0] ace_awbar,
    output wire                                    [1:0] ace_awburst,
    output wire                                    [3:0] ace_awcache,
    output wire                                    [1:0] ace_awdomain,
    output wire                                    [5:0] ace_awid,
    output wire                                    [7:0] ace_awlen,
    output wire                                          ace_awlock,
    output wire                                    [2:0] ace_awprot,
    output wire                                    [3:0] ace_awqos,
    input  wire                                          ace_awready,
    output wire                                    [3:0] ace_awregion,
    output wire                                    [2:0] ace_awsize,
    output wire                                    [2:0] ace_awsnoop,
    output wire                                          ace_awuser,
    output wire                                          ace_awvalid,
    input  wire                                    [5:0] ace_bid,
    output wire                                          ace_bready,
    input  wire                                    [1:0] ace_bresp,
    input  wire                                          ace_buser,
    input  wire                                          ace_bvalid,
    output wire                                          ace_rack,
    input  wire                   [C_ACE_DATA_WIDTH-1:0] ace_rdata,
    input  wire                                    [5:0] ace_rid,
    input  wire                                          ace_rlast,
    output wire                                          ace_rready,
    input  wire                                    [3:0] ace_rresp,
    input  wire                                          ace_ruser,
    input  wire                                          ace_rvalid,
    output wire                                          ace_wack,
    output wire                   [C_ACE_DATA_WIDTH-1:0] ace_wdata,
    output wire                                    [5:0] ace_wid,
    output wire                                          ace_wlast,
    input  wire                                          ace_wready,
    output wire                                   [15:0] ace_wstrb,
    output wire                                          ace_wuser,
    output wire                                          ace_wvalid,

    // Ports of Axi Master Bus Interface M01_AXI
    output wire         [C_M01_AXI_ID_WIDTH-1 : 0] m01_axi_awid,
    output wire       [C_M01_AXI_ADDR_WIDTH-1 : 0] m01_axi_awaddr,
    output wire                                  [7 : 0] m01_axi_awlen,
    output wire                                  [2 : 0] m01_axi_awsize,
    output wire                                  [1 : 0] m01_axi_awburst,
    output wire                                          m01_axi_awlock,
    output wire                                  [3 : 0] m01_axi_awcache,
    output wire                                  [2 : 0] m01_axi_awprot,
    output wire                                  [3 : 0] m01_axi_awqos,
    output wire     [C_M01_AXI_AWUSER_WIDTH-1 : 0] m01_axi_awuser,
    output wire                                          m01_axi_awvalid,
    input  wire                                          m01_axi_awready,
    output wire       [C_M01_AXI_DATA_WIDTH-1 : 0] m01_axi_wdata,
    output wire     [C_M01_AXI_DATA_WIDTH/8-1 : 0] m01_axi_wstrb,
    output wire                                          m01_axi_wlast,
    output wire      [C_M01_AXI_WUSER_WIDTH-1 : 0] m01_axi_wuser,
    output wire                                          m01_axi_wvalid,
    input  wire                                          m01_axi_wready,
    input  wire         [C_M01_AXI_ID_WIDTH-1 : 0] m01_axi_bid,
    input  wire                                  [1 : 0] m01_axi_bresp,
    input  wire      [C_M01_AXI_BUSER_WIDTH-1 : 0] m01_axi_buser,
    input  wire                                          m01_axi_bvalid,
    output wire                                          m01_axi_bready,
    output wire         [C_M01_AXI_ID_WIDTH-1 : 0] m01_axi_arid,
    output wire       [C_M01_AXI_ADDR_WIDTH-1 : 0] m01_axi_araddr,
    output wire                                  [7 : 0] m01_axi_arlen,
    output wire                                  [2 : 0] m01_axi_arsize,
    output wire                                  [1 : 0] m01_axi_arburst,
    output wire                                          m01_axi_arlock,
    output wire                                  [3 : 0] m01_axi_arcache,
    output wire                                  [2 : 0] m01_axi_arprot,
    output wire                                  [3 : 0] m01_axi_arqos,
    output wire     [C_M01_AXI_ARUSER_WIDTH-1 : 0] m01_axi_aruser,
    output wire                                          m01_axi_arvalid,
    input  wire                                          m01_axi_arready,
    input  wire         [C_M01_AXI_ID_WIDTH-1 : 0] m01_axi_rid,
    input  wire       [C_M01_AXI_DATA_WIDTH-1 : 0] m01_axi_rdata,
    input  wire                                  [1 : 0] m01_axi_rresp,
    input  wire                                          m01_axi_rlast,
    input  wire      [C_M01_AXI_RUSER_WIDTH-1 : 0] m01_axi_ruser,
    input  wire                                          m01_axi_rvalid,
    output wire                                          m01_axi_rready,
    
    // Configuration Port
    input  wire          [C_CONFIG_AXI_ADDR_WIDTH-1 : 0] config_axi_awaddr,
    input  wire                                  [2 : 0] config_axi_awprot,
    input  wire                                          config_axi_awvalid,
    output wire                                          config_axi_awready,
    input  wire          [C_CONFIG_AXI_DATA_WIDTH-1 : 0] config_axi_wdata,
    input  wire      [(C_CONFIG_AXI_DATA_WIDTH/8)-1 : 0] config_axi_wstrb,
    input  wire                                          config_axi_wvalid,
    output wire                                          config_axi_wready,
    output wire                                  [1 : 0] config_axi_bresp,
    output wire                                          config_axi_bvalid,
    input  wire                                          config_axi_bready,
    input  wire          [C_CONFIG_AXI_ADDR_WIDTH-1 : 0] config_axi_araddr,
    input  wire                                  [2 : 0] config_axi_arprot,
    input  wire                                          config_axi_arvalid,
    output wire                                          config_axi_arready,
    output wire          [C_CONFIG_AXI_DATA_WIDTH-1 : 0] config_axi_rdata,
    output wire                                  [1 : 0] config_axi_rresp,
    output wire                                          config_axi_rvalid,
    input  wire                                          config_axi_rready,

    // User Accelerator Interface - Instruction
    output wire                                          instr_ready_o, 
    input  wire                                          instr_valid_i,
    input  wire                                [63 : 0]  instr_i,   
    // User Accelerator Interface - Data
    output wire                                          data_ready_o, 
    input  wire                                          data_valid_i,
    input  wire                               [1023 : 0] data_i, 

    // User Accelerator Interface - Response
    input  wire                                          resp_ready_i, 
    output wire                                          resp_valid_o,
    output wire                               [1033 : 0] resp_o,

    // User Accelerator Interface - Snoop
    // Request
    output wire                                          snp_usr_req_valid_o, 
    input  wire                                          snp_usr_req_ready_i,
    output wire                                 [54 : 0] snp_usr_req_o,             
    // Response
    input  wire                                          snp_usr_resp_valid_i, 
    output wire                                          snp_usr_resp_ready_o,
    input  wire                                [523 : 0] snp_usr_resp_i
);

    // Connect <controller> to <mi_arbiter>
    // Read Unit 
    rpf_mi_ru_if                sif_mi_ru_1();
    // Write Unit
    rpf_mi_wu_if                sif_mi_wu_1();

    // Connect <mi_arbiter> to <memory_interface>
    // Read Unit 
    rpf_mi_ru_if                mif_mi_ru();
    // Write Unit
    rpf_mi_wu_if                mif_mi_wu();

    // Connect <snoop_handler> to <ci_arbiter>
    // Read Unit
    rpf_ci_ru_if                sif_ci_ru_1();
    // Snoop Unit
    rpf_ci_su_if                sif_ci_su_1();

    // Connect <controller> to <blocker>
    // Read Unit
    rpf_ci_ru_if                if_ci_ru();
    // Write Unit
    rpf_ci_wu_if                if_ci_wu();

    // Connect <blocker> to <ci_arbiter>
    // Read Unit
    rpf_ci_ru_if                if_ci_ru_blk();
    // Write Unit
    rpf_ci_wu_if                if_ci_wu_blk();

    // Connect <ci_arbiter> to <coherent_interface>
    // Read Unit
    rpf_ci_ru_if                mif_ci_ru();
    // Write Unit
    rpf_ci_wu_if                mif_ci_wu();
    // Snoop Unit
    rpf_ci_su_if                mif_ci_su();

    // Connect <snoop_handler> to <blocker>
    logic                       snoop_handler_busy;

    // Connect <controller> to <snoop_monitor> 
    rpf_snp_mon_if              snp_mon_if();                                

    // Connect <snoop_monitor> to <snoop_handler>
    rpf_snp_if                  snp_ci_if();

    // Register File Interface
    rpf_rf_if                   regs_if();

    // AXI-Full Interface
    rpf_axi_if                  axi_if();

    // ACE Interface
    rpf_ace_if                  ace_if();

    // AXI-Lite Interface
    rggen_axi4lite_if           config_port();

    // Connect <instr_fifo> to <controller>
    logic                       instr_fifo_ready;
    logic                       instr_fifo_valid;
    isa_pkg::instr_t            instr_fifo_n;

    // Connect <data_fifo> to <controller>
    logic                       data_fifo_ready;
    logic                       data_fifo_valid;
    rpf_pkg::data_transfer_t    data_fifo_n;

    // Connect <resp_fifo> to <controller>
    logic                       resp_fifo_ready;
    logic                       resp_fifo_valid;
    isa_pkg::resp_t             resp_fifo_n;

//******************************************************************************
// Instruction & Response Passing Mechanisms
//******************************************************************************
    
    stream_fifo #(
        .DATA_WIDTH(64),
        .DEPTH(FIFO_DEPTH),
        .T(isa_pkg::instr_t)
    ) i_instr_fifo (
        .clk_i,
        .rst_ni,
        .flush_i(1'b0),
        .testmode_i(1'b0),
        .usage_o(),
        // IP Interface
        .data_o(instr_fifo_n),
        .valid_o(instr_fifo_valid), // Not Empty
        .ready_i(instr_fifo_ready),
        // User Accelerator Interface
        .data_i(instr_i),
        .valid_i(instr_valid_i),
        .ready_o(instr_ready_o) // Not Full
    );

    stream_fifo #(
        .DATA_WIDTH(1024),
        .DEPTH(FIFO_DEPTH),
        .T(rpf_pkg::data_transfer_t)
    ) i_data_fifo (
        .clk_i,
        .rst_ni,
        .flush_i(1'b0),
        .testmode_i(1'b0),
        .usage_o(),
        // IP Interface
        .data_o(data_fifo_n),
        .valid_o(data_fifo_valid), // Not Empty
        .ready_i(data_fifo_ready),
        // User Accelerator Interface
        .data_i(data_i),
        .valid_i(data_valid_i),
        .ready_o(data_ready_o) // Not Full
    );

    stream_fifo #(
        .DATA_WIDTH(1034),
        .DEPTH(FIFO_DEPTH),
        .T(isa_pkg::resp_t)
    ) i_resp_fifo (
        .clk_i,
        .rst_ni,
        .flush_i(1'b0),
        .testmode_i(1'b0),
        .usage_o(),
        // IP Interface
        .data_o(resp_o),
        .valid_o(resp_valid_o), // Not Empty
        .ready_i(resp_ready_i),
        // User Accelerator Interface
        .data_i(resp_fifo_n),
        .valid_i(resp_fifo_valid),
        .ready_o(resp_fifo_ready) // Not Full
    );

//******************************************************************************
// Memory Interface Arbiter
//******************************************************************************

    mi_arbiter #(

    ) i_mi_arbiter (
        .clk_i(clk_i),
        .rst_ni(rst_ni),
        //*************************** MI AXI Read Unit ********************************
        // Input Channel - slave read unit interface 1 (RPF Controller)
        .sif_ru_1(sif_mi_ru_1.slave),
        // Output Channel - master read interface
        .mif_ru(mif_mi_ru.master),

        //*************************** MI AXI Write Unit *******************************
        // Input Channel - slave write unit interface 1 (RPF Controller)
        .sif_wu_1(sif_mi_wu_1.slave),
        // Output Channel - master write unit interface
        .mif_wu(mif_mi_wu.master)
    );

//******************************************************************************
// Memory Interface
//******************************************************************************

    axi_decomposer #(
        .ADDR_WIDTH (C_M01_AXI_ADDR_WIDTH),
        .DATA_WIDTH (C_M01_AXI_DATA_WIDTH),
        .ID_WIDTH   (C_M01_AXI_ID_WIDTH),
        .USER_WIDTH (1),
        .prot_t     (axi_pkg::prot_t),
        .resp_t     (axi_pkg::resp_t),
        .burst_t    (axi_pkg::burst_t),
        .cache_t    (axi_pkg::cache_t),
        .len_t      (axi_pkg::len_t),
        .size_t     (axi_pkg::size_t),
        .qos_t      (axi_pkg::qos_t)
    ) i_axi_decomposer(
        // Input - Interface Composed
        .sif (axi_if.slave),

        // Output - Interface Decomposed
        .awid_o     (m01_axi_awid     ),
        .awaddr_o   (m01_axi_awaddr   ),
        .awlen_o    (m01_axi_awlen    ),
        .awsize_o   (m01_axi_awsize   ),
        .awburst_o  (m01_axi_awburst  ),
        .awlock_o   (m01_axi_awlock   ),
        .awcache_o  (m01_axi_awcache  ),
        .awprot_o   (m01_axi_awprot   ),
        .awqos_o    (m01_axi_awqos    ),
        .awuser_o   (m01_axi_awuser   ),
        .awvalid_o  (m01_axi_awvalid  ),
        .awready_i  (m01_axi_awready  ),
        .wdata_o    (m01_axi_wdata    ),
        .wstrb_o    (m01_axi_wstrb    ),
        .wlast_o    (m01_axi_wlast    ),
        .wuser_o    (m01_axi_wuser    ),
        .wvalid_o   (m01_axi_wvalid   ),
        .wready_i   (m01_axi_wready   ),
        .bid_i      (m01_axi_bid      ),
        .bresp_i    (m01_axi_bresp    ),
        .buser_i    (m01_axi_buser    ),
        .bvalid_i   (m01_axi_bvalid   ),
        .bready_o   (m01_axi_bready   ),
        .arid_o     (m01_axi_arid     ),
        .araddr_o   (m01_axi_araddr   ),
        .arlen_o    (m01_axi_arlen    ),
        .arsize_o   (m01_axi_arsize   ),
        .arburst_o  (m01_axi_arburst  ),
        .arlock_o   (m01_axi_arlock   ),
        .arcache_o  (m01_axi_arcache  ),
        .arprot_o   (m01_axi_arprot   ),
        .arqos_o    (m01_axi_arqos    ),
        .aruser_o   (m01_axi_aruser   ),
        .arvalid_o  (m01_axi_arvalid  ),
        .arready_i  (m01_axi_arready  ),
        .rid_i      (m01_axi_rid      ),
        .rdata_i    (m01_axi_rdata    ),
        .rresp_i    (m01_axi_rresp    ),
        .rlast_i    (m01_axi_rlast    ),
        .ruser_i    (m01_axi_ruser    ),
        .rvalid_i   (m01_axi_rvalid   ),
        .rready_o   (m01_axi_rready   )
    );

    memory_interface #(
        .mi_read_req_t     ( rpf_mi_pkg::mi_read_req_t    ),
        .mi_read_resp_t    ( rpf_mi_pkg::mi_read_resp_t   ),
        .mi_ar_chan_t      ( rpf_mi_pkg::mi_ar_chan_t     ),
        .mi_r_chan_t       ( rpf_mi_pkg::mi_r_chan_t      ),
        .mi_write_req_t    ( rpf_mi_pkg::mi_write_req_t   ),
        .mi_write_data_t   ( rpf_mi_pkg::mi_write_data_t  ),
        .mi_write_resp_t   ( rpf_mi_pkg::mi_write_resp_t  ),
        .mi_aw_chan_t      ( rpf_mi_pkg::mi_aw_chan_t     ),
        .mi_w_chan_t       ( rpf_mi_pkg::mi_w_chan_t      ),
        .mi_b_chan_t       ( rpf_mi_pkg::mi_b_chan_t      )
    ) i_memory_interface( 
        .clk_i              ( clk_i                 ),
        .rst_ni             ( rst_ni                ),
    //******************************** Read Unit *******************************
        .sif_ru(mif_mi_ru.slave),

    //******************************** Write Unit ******************************
        .sif_wu(mif_mi_wu.slave),

    //******************************** AXI Out *********************************
        .mif (axi_if.master)
    );

//******************************************************************************
// Coherent Interface Arbiter
//******************************************************************************

    ci_arbiter #(
        .ci_read_req_t(rpf_ci_pkg::ci_read_req_t)
    ) i_ci_arbiter(
        .clk_i,
        .rst_ni,
        //*************************** CI ACE Read Unit *************************
        // Input Channel - slave read unit interface 1 (Snoop Handler)
        .sif_ru_1(sif_ci_ru_1.slave),
        // Input Channel - slave read unit interface 2 (RPF Controller)
        .sif_ru_2(if_ci_ru_blk.slave),
        // Output Channel - master read unit interface
        .mif_ru(mif_ci_ru.master),

        //*************************** CI ACE Write Unit ************************
        // Input Channel - slave write unit interface 1 (RPF Controller)
        .sif_wu_1(if_ci_wu_blk.slave),
        // Output Channel - master write unit interface
        .mif_wu(mif_ci_wu.master),

        //*************************** CI ACE Snoop Unit ************************
        // Input Channel - slave snoop unit interface 1 (Snoop Handler)
        .sif_su_1(sif_ci_su_1.slave),
        // Output Channel - master snoop unit interface
        .mif_su(mif_ci_su.master)
    );

    blocker #(
        .ci_read_req_t   (rpf_ci_pkg::ci_read_req_t),
        .ci_read_resp_t  (rpf_ci_pkg::ci_read_resp_t),
        .ci_write_req_t  (rpf_ci_pkg::ci_write_req_t),
        .ci_write_data_t (rpf_ci_pkg::ci_write_data_t),
        .ci_write_resp_t (rpf_ci_pkg::ci_write_resp_t),
        .ci_ar_chan_t    (rpf_ci_pkg::ci_ar_chan_t),
        .ci_r_chan_t     (rpf_ci_pkg::ci_r_chan_t),
        .ci_aw_chan_t    (rpf_ci_pkg::ci_aw_chan_t),
        .ci_w_chan_t     (rpf_ci_pkg::ci_w_chan_t),
        .ci_b_chan_t     (rpf_ci_pkg::ci_b_chan_t),
        .ci_ac_chan_t    (rpf_ci_pkg::ci_ac_chan_t),
        .ci_cr_chan_t    (rpf_ci_pkg::ci_cr_chan_t),
        .ci_cd_chan_t    (rpf_ci_pkg::ci_cd_chan_t),
        .ci_ac_req_t     (rpf_ci_pkg::ci_ac_req_t),
        .ci_cr_resp_t    (rpf_ci_pkg::ci_cr_resp_t),
        .ci_cd_resp_t    (rpf_ci_pkg::ci_cd_resp_t)
    ) i_blocker (
        .clk_i,
        .rst_ni,
        .snoop_busy_i    (snoop_handler_busy),
        
        //*************************** CI ACE Write Unit ************************
        .sif_wu          (if_ci_wu.slave),
        .mif_wu          (if_ci_wu_blk.master),
        
        //*************************** CI ACE Read Unit *************************
        .sif_ru          (if_ci_ru.slave),
        .mif_ru          (if_ci_ru_blk.master)
    );

//******************************************************************************
// Coherent Interface
//******************************************************************************
    
    ace_decomposer #(
        .ADDR_WIDTH (C_ACE_ADDR_WIDTH),
        .DATA_WIDTH (C_ACE_DATA_WIDTH),
        .ID_WIDTH   (6),
        .USER_WIDTH (1),
        .prot_t     (axi_pkg::prot_t),
        .resp_t     (axi_pkg::resp_t),
        .burst_t    (axi_pkg::burst_t),
        .cache_t    (axi_pkg::cache_t),
        .len_t      (axi_pkg::len_t),
        .size_t     (axi_pkg::size_t),
        .qos_t      (axi_pkg::qos_t),
        .region_t   (axi_pkg::region_t),
        .arsnoop_t  (ace_pkg::arsnoop_t),
        .awsnoop_t  (ace_pkg::awsnoop_t),
        .acsnoop_t  (ace_pkg::acsnoop_t),
        .acprot_t   (ace_pkg::acprot_t),
        .crresp_t   (ace_pkg::crresp_t),
        .bar_t      (ace_pkg::bar_t),
        .domain_t   (ace_pkg::domain_t),
        .rresp_t    (ace_pkg::rresp_t)
    ) i_ace_decomposer(
        // Input - Interface Composed
        .sif (ace_if.slave),

        // Output - Interface Decomposed
        .ace_acaddr     (ace_acaddr),
        .ace_acprot     (ace_acprot),
        .ace_acready    (ace_acready),
        .ace_acsnoop    (ace_acsnoop),
        .ace_acvalid    (ace_acvalid),
        .ace_crready    (ace_crready),
        .ace_crresp     (ace_crresp),
        .ace_crvalid    (ace_crvalid),
        .ace_cddata     (ace_cddata),
        .ace_cdlast     (ace_cdlast),
        .ace_cdready    (ace_cdready),
        .ace_cdvalid    (ace_cdvalid),
        .ace_araddr     (ace_araddr),
        .ace_arbar      (ace_arbar),
        .ace_arburst    (ace_arburst),
        .ace_arcache    (ace_arcache),
        .ace_ardomain   (ace_ardomain),
        .ace_arid       (ace_arid),
        .ace_arlen      (ace_arlen),
        .ace_arlock     (ace_arlock),
        .ace_arprot     (ace_arprot),
        .ace_arqos      (ace_arqos),
        .ace_arready    (ace_arready),
        .ace_arregion   (ace_arregion),
        .ace_arsize     (ace_arsize),
        .ace_arsnoop    (ace_arsnoop),
        .ace_aruser     (ace_aruser),
        .ace_arvalid    (ace_arvalid),
        .ace_awaddr     (ace_awaddr),
        .ace_awbar      (ace_awbar),
        .ace_awburst    (ace_awburst),
        .ace_awcache    (ace_awcache),
        .ace_awdomain   (ace_awdomain),
        .ace_awid       (ace_awid),
        .ace_awlen      (ace_awlen),
        .ace_awlock     (ace_awlock),
        .ace_awprot     (ace_awprot),
        .ace_awqos      (ace_awqos),
        .ace_awready    (ace_awready),
        .ace_awregion   (ace_awregion),
        .ace_awsize     (ace_awsize),
        .ace_awsnoop    (ace_awsnoop),
        .ace_awuser     (ace_awuser),
        .ace_awvalid    (ace_awvalid),
        .ace_bid        (ace_bid),
        .ace_bready     (ace_bready),
        .ace_bresp      (ace_bresp),
        .ace_buser      (ace_buser),
        .ace_bvalid     (ace_bvalid),
        .ace_rack       (ace_rack),
        .ace_rdata      (ace_rdata),
        .ace_rid        (ace_rid),
        .ace_rlast      (ace_rlast),
        .ace_rready     (ace_rready),
        .ace_rresp      (ace_rresp),
        .ace_ruser      (ace_ruser),
        .ace_rvalid     (ace_rvalid),
        .ace_wack       (ace_wack),
        .ace_wdata      (ace_wdata),
        .ace_wid        (ace_wid),
        .ace_wlast      (ace_wlast),
        .ace_wready     (ace_wready),
        .ace_wstrb      (ace_wstrb),
        .ace_wuser      (ace_wuser),
        .ace_wvalid     (ace_wvalid)
    );
    
    coherent_interface #(
        .ci_read_req_t   (rpf_ci_pkg::ci_read_req_t),
        .ci_read_resp_t  (rpf_ci_pkg::ci_read_resp_t),
        .ci_write_req_t  (rpf_ci_pkg::ci_write_req_t),
        .ci_write_data_t (rpf_ci_pkg::ci_write_data_t),
        .ci_write_resp_t (rpf_ci_pkg::ci_write_resp_t),
        .ci_ar_chan_t    (rpf_ci_pkg::ci_ar_chan_t),
        .ci_r_chan_t     (rpf_ci_pkg::ci_r_chan_t),
        .ci_aw_chan_t    (rpf_ci_pkg::ci_aw_chan_t),
        .ci_w_chan_t     (rpf_ci_pkg::ci_w_chan_t),
        .ci_b_chan_t     (rpf_ci_pkg::ci_b_chan_t),
        .ci_ac_chan_t    (rpf_ci_pkg::ci_ac_chan_t),
        .ci_cr_chan_t    (rpf_ci_pkg::ci_cr_chan_t),
        .ci_cd_chan_t    (rpf_ci_pkg::ci_cd_chan_t),
        .ci_ac_req_t     (rpf_ci_pkg::ci_ac_req_t),
        .ci_cr_resp_t    (rpf_ci_pkg::ci_cr_resp_t),
        .ci_cd_resp_t    (rpf_ci_pkg::ci_cd_resp_t)
    ) i_coherent_interface ( 
        .clk_i              ( clk_i             ),
        .rst_ni             ( rst_ni            ),
    //******************************** Read Unit *******************************
        // Slave Interface - Read Request and Response
        .sif_ru(mif_ci_ru.slave),
    //******************************** Write Unit ******************************
        // Slave Interface - Write Request, Data and Response
        .sif_wu(mif_ci_wu.slave),

    //******************************** Snoop Unit ******************************
        // Slave Interface - Snoop Request, Data and Response
        .sif_su(mif_ci_su.slave),

        //******************************** ACE Out *********************************
        .mif (ace_if.master)
    );

//******************************************************************************
// Snoop Handler
//****************************************************************************** 

    snoop_handler #(
        .ci_read_req_t(rpf_ci_pkg::ci_read_req_t),
        .ci_read_resp_t(rpf_ci_pkg::ci_read_resp_t),
        .ci_ac_req_t(rpf_ci_pkg::ci_ac_req_t),
        .ci_cr_resp_t(rpf_ci_pkg::ci_cr_resp_t),
        .ci_cd_resp_t(rpf_ci_pkg::ci_cd_resp_t),
        .snp_resp_t(rpf_snp_pkg::snp_resp_t),
        .snp_req_t(rpf_snp_pkg::snp_req_t)
    ) i_snoop_handler ( 
        .clk_i              ( clk_i         ),
        .rst_ni             ( rst_ni        ),
        //************************** CI ACE Snoop Unit *************************
        .mif_su             (sif_ci_su_1.master),
        
        //************************** RPF Controller ****************************
        .snp_ci_mif          (snp_ci_if.master),

        //*************************** CI ACE Read Unit *************************
        .mif_ru             (sif_ci_ru_1.master),

        .busy_o             (snoop_handler_busy)
    );

//******************************************************************************
// Snoop Monitor
//******************************************************************************
    snoop_monitor #(
        .snp_req_t(rpf_snp_pkg::snp_req_t), 
        .snp_mon_req_t(snp_monitor_pkg::snp_mon_req_t),
        .wp_entry_t(snp_monitor_pkg::wp_entry_t),
        .snp_usr_req_t(snp_monitor_pkg::snp_usr_req_t),
        .snp_usr_resp_t(snp_monitor_pkg::snp_usr_resp_t),
        .NUM_ENTRIES(NUM_ENTRIES)
    ) i_snoop_monitor (
        .clk_i,
        .rst_ni,

        //************************** RPF Controller ********************************
        .snp_mon_sif        (snp_mon_if.slave),

        //************************* Snoop Handler Interface  ***********************
        .snp_ci_sif         (snp_ci_if.slave),

        //************************** User Accelerator Interface ******************************
        // Request
        .snp_usr_req_valid_o(snp_usr_req_valid_o), 
        .snp_usr_req_ready_i(snp_usr_req_ready_i),
        .snp_usr_req_o(snp_usr_req_o),             
        // Response
        .snp_usr_resp_valid_i(snp_usr_resp_valid_i), 
        .snp_usr_resp_ready_o(snp_usr_resp_ready_o),
        .snp_usr_resp_i(snp_usr_resp_i)
    );

//******************************************************************************
// RPF Controller
//******************************************************************************
    rpf_controller #(
        .mi_read_req_t      ( rpf_mi_pkg::mi_read_req_t       ),
        .mi_read_resp_t     ( rpf_mi_pkg::mi_read_resp_t      ),
        .mi_ar_chan_t       ( rpf_mi_pkg::mi_ar_chan_t        ),
        .mi_r_chan_t        ( rpf_mi_pkg::mi_r_chan_t         ),
        .mi_write_req_t     ( rpf_mi_pkg::mi_write_req_t      ),
        .mi_write_data_t    ( rpf_mi_pkg::mi_write_data_t     ),
        .mi_write_resp_t    ( rpf_mi_pkg::mi_write_resp_t     ),
        .mi_aw_chan_t       ( rpf_mi_pkg::mi_aw_chan_t        ),
        .mi_w_chan_t        ( rpf_mi_pkg::mi_w_chan_t         ),
        .mi_b_chan_t        ( rpf_mi_pkg::mi_b_chan_t         ),
        .ci_read_req_t      ( rpf_ci_pkg::ci_read_req_t       ),
        .ci_read_resp_t     ( rpf_ci_pkg::ci_read_resp_t      ),
        .ci_write_req_t     ( rpf_ci_pkg::ci_write_req_t      ),
        .ci_write_data_t    ( rpf_ci_pkg::ci_write_data_t     ),
        .ci_write_resp_t    ( rpf_ci_pkg::ci_write_resp_t     ),
        .snp_mon_req_t      ( snp_monitor_pkg::snp_mon_req_t  ),
        .snp_mon_resp_t     ( snp_monitor_pkg::snp_mon_resp_t ),
        .acaddr_t           ( rpf_ci_pkg::acaddr_t            ),
        .addr_t             ( rpf_mi_pkg::addr_t              ),
        .cache_line_t       ( rpf_pkg::cache_line_t           ),
        .instr_t            ( isa_pkg::instr_t                ),
        .resp_t             ( isa_pkg::resp_t                 ),
        .resp_type_t        ( isa_pkg::resp_type_t            ),
        .data_transfer_t    ( rpf_pkg::data_transfer_t        ),
        .compl_t            ( logic                           ),
        .len_t              ( axi_pkg::len_t                  ),
        .id_t               ( isa_pkg::id_t                   )
    ) i_rpf_controller(
        .clk_i  ( clk_i ),
        .rst_ni ( rst_ni),

        //********************** Instruction & Data Signals  ***********************
        // Input [<instr_fifo> 2 <controller>] - Instruction FIFO
        .instr_fifo_ready_o ( instr_fifo_ready      ),
        .instr_fifo_valid_i ( instr_fifo_valid      ),
        .instr_fifo_i       ( instr_fifo_n          ),
        // Input [<data_fifo> 2 <controller>] - Data FIFO
        .data_fifo_ready_o  ( data_fifo_ready       ),
        .data_fifo_valid_i  ( data_fifo_valid       ),
        .data_fifo_i        ( data_fifo_n           ),
        // Output - Response
        .resp_fifo_ready_i  ( resp_fifo_ready       ),
        .resp_fifo_valid_o  ( resp_fifo_valid       ),
        .resp_fifo_o        ( resp_fifo_n           ),

        //****************************** Memory Interface  *********************
        // Output [<controller> 2 <mi_arbiter>] - Read Unit
        .mi_ru_if           ( sif_mi_ru_1.master    ),

        // Output [<controller> 2 <mi_arbiter>]  - Write Unit
        .mi_wu_if           ( sif_mi_wu_1.master    ),

        //****************************** Coherent Interface  *******************
        // Output [<controller> 2 <blocker>] - Read Unit
        .ci_ru_mif          ( if_ci_ru.master       ),
        // Output [<controller> 2 <blocker>] - Write Unit
        .ci_wu_mif          ( if_ci_wu.master       ),

        //************************* Snoop Monitor Interface  *******************
        .snp_mon_mif        ( snp_mon_if.master     ),

        //************************* Register File Interface  *******************
        // Input [<snoop_handler> 2 <controller>]  - Read Registers 
        .regs_if            ( regs_if.slave        )
    );

//******************************************************************************
// Register File
//******************************************************************************
    
    axi4lite_composer #(
        .ADDRESS_WIDTH(C_CONFIG_AXI_ADDR_WIDTH),
        .DATA_WIDTH(C_CONFIG_AXI_DATA_WIDTH),
        .prot_t(axi_pkg::prot_t),
        .resp_t(axi_pkg::resp_t)
    ) i_axi4lite_composer ( 
        // Input - Interface Decomposed
        .awaddr     (config_axi_awaddr  ),
        .awprot     (config_axi_awprot  ),
        .awvalid    (config_axi_awvalid ),
        .awready    (config_axi_awready ),
        .wdata      (config_axi_wdata   ),
        .wstrb      (config_axi_wstrb   ),
        .wvalid     (config_axi_wvalid  ),
        .wready     (config_axi_wready  ),
        .bresp      (config_axi_bresp   ),
        .bvalid     (config_axi_bvalid  ),
        .bready     (config_axi_bready  ),
        .araddr     (config_axi_araddr  ),
        .arprot     (config_axi_arprot  ),
        .arvalid    (config_axi_arvalid ),
        .arready    (config_axi_arready ),
        .rdata      (config_axi_rdata   ),
        .rresp      (config_axi_rresp   ),
        .rvalid     (config_axi_rvalid  ),
        .rready     (config_axi_rready  ),
        
        // Output - Interface Composed
        .mif        (config_port.master )
    );

    rpf_register_file #(
        .ADDRESS_WIDTH(C_CONFIG_AXI_ADDR_WIDTH)
    ) i_rpf_register_file ( 
        .clk_i  (clk_i),
        .rst_ni (rst_ni),

        // Configuration port
        .axi4lite_if    (config_port.slave),

        // Register File
        .regs_if   (regs_if.master)
    );



endmodule
