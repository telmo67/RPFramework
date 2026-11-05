// `timescale 1 ns / 1 ps
`include "bfx_pkg.sv"
`include "bfx_mi_pkg.sv"
`include "bfx_ci_pkg.sv"
`include "bfx_mvc_pkg.sv"
`include "ace_pkg.sv"
`include "bfx_snp_pkg.sv"
`include "rggen_rtl_pkg.sv"
`include "isa_pkg.sv"
`include "snp_monitor_pkg.sv"
`include "bfx_rf_if.sv"
`include "bfx_axi_if.sv"
`include "bfx_ace_if.sv"
`include "bfx_ci_ru_if.sv"
`include "bfx_ci_wu_if.sv"
`include "bfx_ci_su_if.sv"
`include "bfx_snp_if.sv"
`include "pulp.svh"

module bfx #(
    // Paremeters of ACE Interface
    parameter integer C_ACE_ADDR_WIDTH	            = 44,
    parameter integer C_ACE_DATA_WIDTH              = 128,
    parameter integer C_ACE_ACSNOOP_WIDTH           = 4,
    // Parameters of Axi Slave Bus Interface M00_AXI
    parameter integer C_M01_AXI_DECIM_ID_WIDTH      = 16,
    parameter integer C_M01_AXI_DECIM_BURST_LEN     = 4,
    parameter integer C_M01_AXI_DECIM_ADDR_WIDTH    = 40,
    parameter integer C_M01_AXI_DECIM_DATA_WIDTH    = 128,
    parameter integer C_M01_AXI_DECIM_AWUSER_WIDTH  = 1,
    parameter integer C_M01_AXI_DECIM_ARUSER_WIDTH  = 1,
    parameter integer C_M01_AXI_DECIM_WUSER_WIDTH   = 1,
    parameter integer C_M01_AXI_DECIM_RUSER_WIDTH   = 1,
    parameter integer C_M01_AXI_DECIM_BUSER_WIDTH   = 1,
    // Parameters of Axi Slave Bus Interface config_AXI
    parameter integer C_CONFIG_AXI_DATA_WIDTH	    = 32,
    parameter integer C_CONFIG_AXI_ADDR_WIDTH	    = 9,
    // Parameters to configure Watchpoint Table
    parameter integer NUM_ENTRIES                   = 8          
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

    // Ports of Axi Master Bus Interface M01_AXI_DECIM
    output wire         [C_M01_AXI_DECIM_ID_WIDTH-1 : 0] m01_axi_decim_awid,
    output wire       [C_M01_AXI_DECIM_ADDR_WIDTH-1 : 0] m01_axi_decim_awaddr,
    output wire                                  [7 : 0] m01_axi_decim_awlen,
    output wire                                  [2 : 0] m01_axi_decim_awsize,
    output wire                                  [1 : 0] m01_axi_decim_awburst,
    output wire                                          m01_axi_decim_awlock,
    output wire                                  [3 : 0] m01_axi_decim_awcache,
    output wire                                  [2 : 0] m01_axi_decim_awprot,
    output wire                                  [3 : 0] m01_axi_decim_awqos,
    output wire     [C_M01_AXI_DECIM_AWUSER_WIDTH-1 : 0] m01_axi_decim_awuser,
    output wire                                          m01_axi_decim_awvalid,
    input  wire                                          m01_axi_decim_awready,
    output wire       [C_M01_AXI_DECIM_DATA_WIDTH-1 : 0] m01_axi_decim_wdata,
    output wire     [C_M01_AXI_DECIM_DATA_WIDTH/8-1 : 0] m01_axi_decim_wstrb,
    output wire                                          m01_axi_decim_wlast,
    output wire      [C_M01_AXI_DECIM_WUSER_WIDTH-1 : 0] m01_axi_decim_wuser,
    output wire                                          m01_axi_decim_wvalid,
    input  wire                                          m01_axi_decim_wready,
    input  wire         [C_M01_AXI_DECIM_ID_WIDTH-1 : 0] m01_axi_decim_bid,
    input  wire                                  [1 : 0] m01_axi_decim_bresp,
    input  wire      [C_M01_AXI_DECIM_BUSER_WIDTH-1 : 0] m01_axi_decim_buser,
    input  wire                                          m01_axi_decim_bvalid,
    output wire                                          m01_axi_decim_bready,
    output wire         [C_M01_AXI_DECIM_ID_WIDTH-1 : 0] m01_axi_decim_arid,
    output wire       [C_M01_AXI_DECIM_ADDR_WIDTH-1 : 0] m01_axi_decim_araddr,
    output wire                                  [7 : 0] m01_axi_decim_arlen,
    output wire                                  [2 : 0] m01_axi_decim_arsize,
    output wire                                  [1 : 0] m01_axi_decim_arburst,
    output wire                                          m01_axi_decim_arlock,
    output wire                                  [3 : 0] m01_axi_decim_arcache,
    output wire                                  [2 : 0] m01_axi_decim_arprot,
    output wire                                  [3 : 0] m01_axi_decim_arqos,
    output wire     [C_M01_AXI_DECIM_ARUSER_WIDTH-1 : 0] m01_axi_decim_aruser,
    output wire                                          m01_axi_decim_arvalid,
    input  wire                                          m01_axi_decim_arready,
    input  wire         [C_M01_AXI_DECIM_ID_WIDTH-1 : 0] m01_axi_decim_rid,
    input  wire       [C_M01_AXI_DECIM_DATA_WIDTH-1 : 0] m01_axi_decim_rdata,
    input  wire                                  [1 : 0] m01_axi_decim_rresp,
    input  wire                                          m01_axi_decim_rlast,
    input  wire      [C_M01_AXI_DECIM_RUSER_WIDTH-1 : 0] m01_axi_decim_ruser,
    input  wire                                          m01_axi_decim_rvalid,
    output wire                                          m01_axi_decim_rready,
    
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
    input  wire                                [523 : 0] snp_usr_resp_i,

    // Debug Port, 
    output wire [1:0]                                    ci_ace_ar_chan_state,
    output wire [1:0]                                    ci_ace_r_chan_state,
    output wire [1:0]                                    ci_ace_aw_chan_state,
    output wire [1:0]                                    ci_ace_w_chan_state,
    output wire [1:0]                                    ci_ace_b_chan_state,
    output wire [1:0]                                    ci_ace_ac_chan_state,
    output wire [1:0]                                    ci_ace_cr_chan_state,
    output wire [1:0]                                    ci_ace_cd_chan_state,

    // output [] wire                                       mi_ace_ar_chan_state,
    // output [] wire                                       mi_ace_r_chan_state,
    // output [] wire                                       mi_ace_aw_chan_state,
    // output [] wire                                       mi_ace_W_chan_state,
    output wire [1:0]                                    ci_arbiter_ru_state,
    output wire                                          ci_arbiter_ru_sel,   
    //output wire [1:0]                                     ci_arbiter_wu_state,
    //output wire [1:0]                                     ci_arbiter_su_state,
    //output wire [2:0]                                     snp_handler_ctrl_state,
    //output wire [1:0]                                     snp_handler_reply_state,
    //output wire [3:0]                                     snp_handler_dvm_state
    // output [] wire                                       fnb_controller_state,
    output wire [2:0]                                    cnt_state, 
    output wire [1:0]                                    instr_state,
    output wire [1:0]                                    ru_mux_sel,
    output wire [1:0]                                    wu_mux_sel,
    output wire [1:0]                                    su_mux_sel,
    output wire [2:0]                                    instr_fifo_usage,
    output wire [2:0]                                    data_fifo_usage,
    output wire [2:0]                                    resp_fifo_usage,
    output wire                                          w_done_o,
    output wire                                          hit_en_o,
    output wire [2:0]                                    wp_id_o,
    output wire [2:0]                                    mon_comp_state,
    output wire [2:0]                                    mon_ctrl_state,
    output wire [2:0]                                    wp_entry_cnt                                               
);

    // Connect <controller> to <mi_arbiter>
    // Read Unit 
    bfx_mi_ru_if                sif_mi_ru_1();
    // Write Unit
    bfx_mi_wu_if                sif_mi_wu_1();

    // Connect <mi_arbiter> to <memory_interface>
    // Read Unit 
    bfx_mi_ru_if                mif_mi_ru();
    // Write Unit
    bfx_mi_wu_if                mif_mi_wu();

    // Connect <snoop_handler> to <ci_arbiter>
    // Read Unit
    bfx_ci_ru_if                sif_ci_ru_1();
    // Snoop Unit
    bfx_ci_su_if                sif_ci_su_1();

    // Connect <controller> to <blocker>
    // Read Unit
    bfx_ci_ru_if                if_ci_ru();
    // Write Unit
    bfx_ci_wu_if                if_ci_wu();

    // Connect <blocker> to <ci_arbiter>
    // Read Unit
    bfx_ci_ru_if                if_ci_ru_blk();
    // Write Unit
    bfx_ci_wu_if                if_ci_wu_blk();

    // Connect <ci_arbiter> to <coherent_interface>
    // Read Unit
    bfx_ci_ru_if                mif_ci_ru();
    // Write Unit
    bfx_ci_wu_if                mif_ci_wu();
    // Snoop Unit
    bfx_ci_su_if                mif_ci_su();

    // Connect <snoop_handler> to <blocker>
    logic                       snoop_handler_busy;

    // Connect <controller> to <snoop_monitor> 
    bfx_snp_mon_if              snp_mon_if();                                

    // Connect <snoop_monitor> to <snoop_handler>
    bfx_snp_if                  snp_ci_if();

    // Register File Interface
    bfx_rf_if                   regs_if();

    // AXI-Full Interface
    bfx_axi_if                  axi_if();

    // ACE Interface
    bfx_ace_if                  ace_if();

    // AXI-Lite Interface
    rggen_axi4lite_if           config_port();

    // Connect <instr_fifo> to <controller>
    logic                       instr_fifo_ready;
    logic                       instr_fifo_valid;
    isa_pkg::instr_t            instr_fifo_n;

    // Connect <data_fifo> to <controller>
    logic                       data_fifo_ready;
    logic                       data_fifo_valid;
    bfx_pkg::data_transfer_t    data_fifo_n;

    // Connect <resp_fifo> to <controller>
    logic                       resp_fifo_ready;
    logic                       resp_fifo_valid;
    isa_pkg::resp_t             resp_fifo_n;

//******************************************************************************
// Instruction & Response Passing Mechanisms
//******************************************************************************
    
    stream_fifo #(
        .DATA_WIDTH(64),
        .DEPTH(4),
        .T(isa_pkg::instr_t)
    ) i_instr_fifo (
        .clk_i,
        .rst_ni,
        .flush_i(1'b0),
        .testmode_i(1'b0),
        .usage_o(instr_fifo_usage),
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
        .DEPTH(4),
        .T(bfx_pkg::data_transfer_t)
    ) i_data_fifo (
        .clk_i,
        .rst_ni,
        .flush_i(1'b0),
        .testmode_i(1'b0),
        .usage_o(data_fifo_usage),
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
        .DEPTH(4),
        .T(isa_pkg::resp_t)
    ) i_resp_fifo (
        .clk_i,
        .rst_ni,
        .flush_i(1'b0),
        .testmode_i(1'b0),
        .usage_o(resp_fifo_usage),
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
        // Input Channel - slave read unit interface 1 (BFX Controller)
        .sif_ru_1(sif_mi_ru_1.slave),
        // Output Channel - master read interface
        .mif_ru(mif_mi_ru.master),

        //*************************** MI AXI Write Unit *******************************
        // Input Channel - slave write unit interface 1 (BFX Controller)
        .sif_wu_1(sif_mi_wu_1.slave),
        // Output Channel - master write unit interface
        .mif_wu(mif_mi_wu.master)
    );

//******************************************************************************
// Memory Interface
//******************************************************************************

    axi_decomposer #(
        .ADDR_WIDTH (C_M01_AXI_DECIM_ADDR_WIDTH),
        .DATA_WIDTH (C_M01_AXI_DECIM_DATA_WIDTH),
        .ID_WIDTH   (C_M01_AXI_DECIM_ID_WIDTH),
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
        .awid_o     (m01_axi_decim_awid     ),
        .awaddr_o   (m01_axi_decim_awaddr   ),
        .awlen_o    (m01_axi_decim_awlen    ),
        .awsize_o   (m01_axi_decim_awsize   ),
        .awburst_o  (m01_axi_decim_awburst  ),
        .awlock_o   (m01_axi_decim_awlock   ),
        .awcache_o  (m01_axi_decim_awcache  ),
        .awprot_o   (m01_axi_decim_awprot   ),
        .awqos_o    (m01_axi_decim_awqos    ),
        .awuser_o   (m01_axi_decim_awuser   ),
        .awvalid_o  (m01_axi_decim_awvalid  ),
        .awready_i  (m01_axi_decim_awready  ),
        .wdata_o    (m01_axi_decim_wdata    ),
        .wstrb_o    (m01_axi_decim_wstrb    ),
        .wlast_o    (m01_axi_decim_wlast    ),
        .wuser_o    (m01_axi_decim_wuser    ),
        .wvalid_o   (m01_axi_decim_wvalid   ),
        .wready_i   (m01_axi_decim_wready   ),
        .bid_i      (m01_axi_decim_bid      ),
        .bresp_i    (m01_axi_decim_bresp    ),
        .buser_i    (m01_axi_decim_buser    ),
        .bvalid_i   (m01_axi_decim_bvalid   ),
        .bready_o   (m01_axi_decim_bready   ),
        .arid_o     (m01_axi_decim_arid     ),
        .araddr_o   (m01_axi_decim_araddr   ),
        .arlen_o    (m01_axi_decim_arlen    ),
        .arsize_o   (m01_axi_decim_arsize   ),
        .arburst_o  (m01_axi_decim_arburst  ),
        .arlock_o   (m01_axi_decim_arlock   ),
        .arcache_o  (m01_axi_decim_arcache  ),
        .arprot_o   (m01_axi_decim_arprot   ),
        .arqos_o    (m01_axi_decim_arqos    ),
        .aruser_o   (m01_axi_decim_aruser   ),
        .arvalid_o  (m01_axi_decim_arvalid  ),
        .arready_i  (m01_axi_decim_arready  ),
        .rid_i      (m01_axi_decim_rid      ),
        .rdata_i    (m01_axi_decim_rdata    ),
        .rresp_i    (m01_axi_decim_rresp    ),
        .rlast_i    (m01_axi_decim_rlast    ),
        .ruser_i    (m01_axi_decim_ruser    ),
        .rvalid_i   (m01_axi_decim_rvalid   ),
        .rready_o   (m01_axi_decim_rready   )
    );

    memory_interface #(
        .mi_read_req_t     ( bfx_mi_pkg::mi_read_req_t    ),
        .mi_read_resp_t    ( bfx_mi_pkg::mi_read_resp_t   ),
        .mi_ar_chan_t      ( bfx_mi_pkg::mi_ar_chan_t     ),
        .mi_r_chan_t       ( bfx_mi_pkg::mi_r_chan_t      ),
        .mi_write_req_t    ( bfx_mi_pkg::mi_write_req_t   ),
        .mi_write_data_t   ( bfx_mi_pkg::mi_write_data_t  ),
        .mi_write_resp_t   ( bfx_mi_pkg::mi_write_resp_t  ),
        .mi_aw_chan_t      ( bfx_mi_pkg::mi_aw_chan_t     ),
        .mi_w_chan_t       ( bfx_mi_pkg::mi_w_chan_t      ),
        .mi_b_chan_t       ( bfx_mi_pkg::mi_b_chan_t      )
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
        .ci_read_req_t(bfx_ci_pkg::ci_read_req_t)
    ) i_ci_arbiter(
        .clk_i,
        .rst_ni,
        //*************************** CI ACE Read Unit *************************
        // Input Channel - slave read unit interface 1 (Snoop Handler)
        .sif_ru_1(sif_ci_ru_1.slave),
        // Input Channel - slave read unit interface 2 (BFX Controller)
        .sif_ru_2(if_ci_ru_blk.slave),
        // Output Channel - master read unit interface
        .mif_ru(mif_ci_ru.master),

        //*************************** CI ACE Write Unit ************************
        // Input Channel - slave write unit interface 1 (BFX Controller)
        .sif_wu_1(if_ci_wu_blk.slave),
        // Output Channel - master write unit interface
        .mif_wu(mif_ci_wu.master),

        //*************************** CI ACE Snoop Unit ************************
        // Input Channel - slave snoop unit interface 1 (Snoop Handler)
        .sif_su_1(sif_ci_su_1.slave),
        // Output Channel - master snoop unit interface
        .mif_su(mif_ci_su.master),

        // Debug Signals
        .arbiter_ru_state_o (ci_arbiter_ru_state),
        .arbiter_ru_sel_o   (ci_arbiter_ru_sel)
        //.arbiter_wu_state_o (ci_arbiter_wu_state),
        //.arbiter_su_state_o (ci_arbiter_su_state)
    );

    blocker #(
        .ci_read_req_t   (bfx_ci_pkg::ci_read_req_t),
        .ci_read_resp_t  (bfx_ci_pkg::ci_read_resp_t),
        .ci_write_req_t  (bfx_ci_pkg::ci_write_req_t),
        .ci_write_data_t (bfx_ci_pkg::ci_write_data_t),
        .ci_write_resp_t (bfx_ci_pkg::ci_write_resp_t),
        .ci_ar_chan_t    (bfx_ci_pkg::ci_ar_chan_t),
        .ci_r_chan_t     (bfx_ci_pkg::ci_r_chan_t),
        .ci_aw_chan_t    (bfx_ci_pkg::ci_aw_chan_t),
        .ci_w_chan_t     (bfx_ci_pkg::ci_w_chan_t),
        .ci_b_chan_t     (bfx_ci_pkg::ci_b_chan_t),
        .ci_ac_chan_t    (bfx_ci_pkg::ci_ac_chan_t),
        .ci_cr_chan_t    (bfx_ci_pkg::ci_cr_chan_t),
        .ci_cd_chan_t    (bfx_ci_pkg::ci_cd_chan_t),
        .ci_ac_req_t     (bfx_ci_pkg::ci_ac_req_t),
        .ci_cr_resp_t    (bfx_ci_pkg::ci_cr_resp_t),
        .ci_cd_resp_t    (bfx_ci_pkg::ci_cd_resp_t)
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
        .ci_read_req_t   (bfx_ci_pkg::ci_read_req_t),
        .ci_read_resp_t  (bfx_ci_pkg::ci_read_resp_t),
        .ci_write_req_t  (bfx_ci_pkg::ci_write_req_t),
        .ci_write_data_t (bfx_ci_pkg::ci_write_data_t),
        .ci_write_resp_t (bfx_ci_pkg::ci_write_resp_t),
        .ci_ar_chan_t    (bfx_ci_pkg::ci_ar_chan_t),
        .ci_r_chan_t     (bfx_ci_pkg::ci_r_chan_t),
        .ci_aw_chan_t    (bfx_ci_pkg::ci_aw_chan_t),
        .ci_w_chan_t     (bfx_ci_pkg::ci_w_chan_t),
        .ci_b_chan_t     (bfx_ci_pkg::ci_b_chan_t),
        .ci_ac_chan_t    (bfx_ci_pkg::ci_ac_chan_t),
        .ci_cr_chan_t    (bfx_ci_pkg::ci_cr_chan_t),
        .ci_cd_chan_t    (bfx_ci_pkg::ci_cd_chan_t),
        .ci_ac_req_t     (bfx_ci_pkg::ci_ac_req_t),
        .ci_cr_resp_t    (bfx_ci_pkg::ci_cr_resp_t),
        .ci_cd_resp_t    (bfx_ci_pkg::ci_cd_resp_t)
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
        .mif (ace_if.master),

        // Debug Signals
        .ar_state_o (ci_ace_ar_chan_state),
        .r_state_o  (ci_ace_r_chan_state),
        .aw_state_o (ci_ace_aw_chan_state),
        .w_state_o  (ci_ace_w_chan_state),
        .b_state_o  (ci_ace_b_chan_state),
        .ac_state_o (ci_ace_ac_chan_state),
        .cr_state_o (ci_ace_cr_chan_state),
        .cd_state_o (ci_ace_cd_chan_state)
    );

//******************************************************************************
// Snoop Handler
//****************************************************************************** 

    snoop_handler #(
        .ci_read_req_t(bfx_ci_pkg::ci_read_req_t),
        .ci_read_resp_t(bfx_ci_pkg::ci_read_resp_t),
        .ci_ac_req_t(bfx_ci_pkg::ci_ac_req_t),
        .ci_cr_resp_t(bfx_ci_pkg::ci_cr_resp_t),
        .ci_cd_resp_t(bfx_ci_pkg::ci_cd_resp_t),
        .snp_resp_t(bfx_snp_pkg::snp_resp_t),
        .snp_req_t(bfx_snp_pkg::snp_req_t)
    ) i_snoop_handler ( 
        .clk_i              ( clk_i         ),
        .rst_ni             ( rst_ni        ),
        //************************** CI ACE Snoop Unit *************************
        .mif_su             (sif_ci_su_1.master),
        
        //************************** BFX Controller ****************************
        .snp_ci_mif          (snp_ci_if.master),

        //*************************** CI ACE Read Unit *************************
        .mif_ru             (sif_ci_ru_1.master),

        .busy_o             (snoop_handler_busy)

        // Debug Siganls
        //.ctrl_state_o       (snp_handler_ctrl_state),
        //.reply_state_o      (snp_handler_reply_state),
        //.dvm_state_o        (snp_handler_dvm_state)
    );

//******************************************************************************
// Snoop Monitor
//******************************************************************************
    snoop_monitor #(
        .snp_req_t(bfx_snp_pkg::snp_req_t), 
        .snp_mon_req_t(snp_monitor_pkg::snp_mon_req_t),
        .wp_entry_t(snp_monitor_pkg::wp_entry_t),
        .snp_usr_req_t(snp_monitor_pkg::snp_usr_req_t),
        .snp_usr_resp_t(snp_monitor_pkg::snp_usr_resp_t),
        .NUM_ENTRIES(NUM_ENTRIES)
    ) i_snoop_monitor (
        .clk_i,
        .rst_ni,

        //************************** BFX Controller ********************************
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
        .snp_usr_resp_i(snp_usr_resp_i),

        // Debug Sinals
        .w_done_o           (w_done_o),
        .hit_en_o           (hit_en_o),
        .wp_id              (wp_id_o),
        .mon_comp_state     (mon_comp_state),
        .mon_ctrl_state     (mon_ctrl_state),
        .wp_entry_cnt       (wp_entry_cnt)
    );

//******************************************************************************
// BFX Controller
//******************************************************************************
    bfx_controller #(
        .mi_read_req_t      ( bfx_mi_pkg::mi_read_req_t       ),
        .mi_read_resp_t     ( bfx_mi_pkg::mi_read_resp_t      ),
        .mi_ar_chan_t       ( bfx_mi_pkg::mi_ar_chan_t        ),
        .mi_r_chan_t        ( bfx_mi_pkg::mi_r_chan_t         ),
        .mi_write_req_t     ( bfx_mi_pkg::mi_write_req_t      ),
        .mi_write_data_t    ( bfx_mi_pkg::mi_write_data_t     ),
        .mi_write_resp_t    ( bfx_mi_pkg::mi_write_resp_t     ),
        .mi_aw_chan_t       ( bfx_mi_pkg::mi_aw_chan_t        ),
        .mi_w_chan_t        ( bfx_mi_pkg::mi_w_chan_t         ),
        .mi_b_chan_t        ( bfx_mi_pkg::mi_b_chan_t         ),
        .ci_read_req_t      ( bfx_ci_pkg::ci_read_req_t       ),
        .ci_read_resp_t     ( bfx_ci_pkg::ci_read_resp_t      ),
        .ci_write_req_t     ( bfx_ci_pkg::ci_write_req_t      ),
        .ci_write_data_t    ( bfx_ci_pkg::ci_write_data_t     ),
        .ci_write_resp_t    ( bfx_ci_pkg::ci_write_resp_t     ),
        .snp_mon_req_t      ( snp_monitor_pkg::snp_mon_req_t  ),
        .snp_mon_resp_t     ( snp_monitor_pkg::snp_mon_resp_t ),
        .acaddr_t           ( bfx_ci_pkg::acaddr_t            ),
        .addr_t             ( bfx_mi_pkg::addr_t              ),
        .cache_line_t       ( bfx_pkg::cache_line_t           ),
        .instr_t            ( isa_pkg::instr_t                ),
        .resp_t             ( isa_pkg::resp_t                 ),
        .resp_type_t        ( isa_pkg::resp_type_t            ),
        .data_transfer_t    ( bfx_pkg::data_transfer_t        ),
        .compl_t            ( logic                           ),
        .len_t              ( axi_pkg::len_t                  ),
        .id_t               ( isa_pkg::id_t                   )
    ) i_bfx_controller(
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
        .regs_if            ( regs_if.slave        ),

        // Debug Signals
        .ctrl_o             ( cnt_state            ),
        .chn_snp_state_o    ( instr_state          ),
        .ru_mux_sel         ( ru_mux_sel           ),
        .wu_mux_sel         ( wu_mux_sel           ),
        .su_mux_sel         ( su_mux_sel           )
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

    bfx_register_file #(
        .ADDRESS_WIDTH(C_CONFIG_AXI_ADDR_WIDTH)
    ) i_bfx_register_file ( 
        .clk_i  (clk_i),
        .rst_ni (rst_ni),

        // Configuration port
        .axi4lite_if    (config_port.slave),

        // Register File
        .regs_if   (regs_if.master)
    );


// //******************************************************************************
// // Devil-in-the-fpga
// //******************************************************************************
//     `define READ_ONCE               4'b0000
//     `define WRITE_LINE_UNIQUE       3'b001
//     `define CLEAN_INVALID           4'b1001
//     `define DVM_COMPLETE            4'b1110
//     `define DVM_MESSAGE             4'b1111
//     `define OKAY                    2'b00
//     `define WRAP                    2'b10
//     `define INCR                    2'b01
    
// // Devil-in-the-fpga AXI-Lite
//     wire [C_CONFIG_AXI_DATA_WIDTH-1:0] w_control_reg;
//     wire [C_CONFIG_AXI_DATA_WIDTH-1:0] w_write_status_reg;
//     wire [C_CONFIG_AXI_DATA_WIDTH-1:0] w_read_status_reg;
//     wire [C_CONFIG_AXI_DATA_WIDTH-1:0] w_delay_reg;
//     wire [C_CONFIG_AXI_DATA_WIDTH-1:0] w_acsnoop_reg;
//     wire [C_CONFIG_AXI_DATA_WIDTH-1:0] w_base_addr_reg;
//     wire [C_CONFIG_AXI_DATA_WIDTH-1:0] w_addr_size_reg;
//     wire [C_CONFIG_AXI_DATA_WIDTH-1:0] w_arsnoop_Data;
//     wire [C_CONFIG_AXI_DATA_WIDTH-1:0] w_l_araddr_Data;
//     wire [C_CONFIG_AXI_DATA_WIDTH-1:0] w_h_araddr_Data;
//     wire [C_CONFIG_AXI_DATA_WIDTH-1:0] w_awsnoop_Data;
//     wire [C_CONFIG_AXI_DATA_WIDTH-1:0] w_l_awaddr_Data;
//     wire [C_CONFIG_AXI_DATA_WIDTH-1:0] w_h_awaddr_Data;
//     wire [C_CONFIG_AXI_DATA_WIDTH-1:0] w_wdata_0_data;
//     wire [C_CONFIG_AXI_DATA_WIDTH-1:0] w_wdata_1_data;
//     wire [C_CONFIG_AXI_DATA_WIDTH-1:0] w_wdata_2_data;
//     wire [C_CONFIG_AXI_DATA_WIDTH-1:0] w_wdata_3_data;
//     wire     [C_ACE_DATA_WIDTH-1:0] w_rdata;
//     wire                      [4:0] w_crresp;
//     wire                            w_crvalid;
//     wire                            w_cdvalid;
//     wire                            w_cdlast;
//     wire                      [3:0] w_snoop_state;
//     wire                      [4:0] w_fsm_devil_state;
//     wire                      [4:0] w_fsm_devil_state_active;
//     wire                      [4:0] w_fsm_devil_controller;
//     wire                            w_end_devil_controller;
//     wire                            w_devil_end;
//     wire                            w_acready;
//     wire                            w_devil_reply;
//     wire                            w_devil_busy;
//     wire                            w_active_devil_busy;
//     wire                            w_wlast; 
//     wire     [C_ACE_DATA_WIDTH-1:0] w_wdata;
//     wire                     [63:0] w_counter; // test porpuses
//     wire     [C_ACE_DATA_WIDTH-1:0] w_buff_0;
//     wire     [C_ACE_DATA_WIDTH-1:0] w_buff_1;
//     wire     [C_ACE_DATA_WIDTH-1:0] w_buff_2;
//     wire     [C_ACE_DATA_WIDTH-1:0] w_buff_3;      
//     wire [(C_ACE_DATA_WIDTH*4)-1:0] w_read_cache_line;
//     wire [(C_ACE_DATA_WIDTH*4)-1:0] w_write_cache_line;                      
//     wire [(C_ACE_DATA_WIDTH*4)-1:0] w_write_cache_line_start_pattern;                      
//     wire [(C_ACE_DATA_WIDTH*4)-1:0] w_write_cache_line_end_pattern;                      
//     wire                     [31:0] w_start_pattern_size_data; 
//     wire                     [31:0] w_end_pattern_size_data; 
//     wire                     [31:0] w_word_index;                      
//     wire                            w_external_mode;
//     wire                            w_end_active_devil; 
//     wire                            w_end_passive_devil; 
//     wire [`CTRL_OUT_SIGNAL_WIDTH-1:0] w_signals_from_controller;
//     wire [(C_ACE_DATA_WIDTH*4)-1:0] w_cache_line_from_devil;
//     wire [(C_ACE_DATA_WIDTH*4)-1:0] w_cache_line_active_devil;
//     wire [(C_ACE_DATA_WIDTH*4)-1:0] w_cache_line_passive_devil;
//     wire                            w_internal_adl_en;
//     wire                            w_internal_adt_en;
//     wire                            w_trigger_active_from_ctrl;
//     wire                            w_reply_type;
//     wire                            w_active_r_phase;
    
//     wire    w_en;
//     assign  w_en = w_control_reg[0];
//     wire    w_devil_en;

//     wire [C_ACE_ADDR_WIDTH-1:0] w_araddr;
//     wire [3:0] w_arsnoop;

//     // Register File Signals
//     wire                        w_control_EN;
//     wire                  [3:0] w_reserved;
//     wire                  [3:0] w_control_FUNC;
//     wire                  [4:0] w_control_CRRESP;
//     wire                        w_control_ACFLT;
//     wire                        w_control_ADDRFLT;
//     wire                        w_reserved1;
//     wire                        w_reserved2;
//     wire                        w_control_ADLEN;
//     wire                        w_control_ADTEN;
//     wire                        w_control_ONESHOT;
//     wire                        w_control_MONEN;
//     wire                  [3:0] w_control_CMD;
//     wire                        w_control_STENDEN;
//     wire                        w_control_SNEAKEN;
//     wire                        w_control_REREADSEN;
//     wire                        w_control_BFX_EN;
//     wire                 [15:0] w_deanon_counter;
//     wire                        w_status_BFX_READY;
//     wire                        w_status_BFX_BURNED;
//     wire [C_ACE_ADDR_WIDTH-1:0] w_output_addr;
//     wire                        w_status_OSH_END;
//     wire                        w_status_OSH_END_hw_set;
//     wire                 [31:0] w_delay_data;
//     wire                  [3:0] w_acsnoop_type;
//     wire                 [31:0] w_base_addr_Data;
//     wire                 [31:0] w_mem_size_Data;
//     wire                 [31:0] w_sneak_target_snoop_data;
//     wire                 [31:0] w_sneak_target_addr_data;
//     wire                 [31:0] w_sneak_target_size_data;
//     wire                 [31:0] w_sneak_addr_data;
//     wire                 [31:0] w_sneak_snoop_data;
//     wire                 [31:0] w_bfx_read_offset;
//     // axi_full_decim signals
//     wire                              w_decim_end;
//     wire                              w_decim_trigger;
//     wire                        [3:0] w_decim_func;
//     wire                              w_decim_read_en;
//     wire                              w_decim_write_en;
//     wire   [(C_ACE_DATA_WIDTH*4)-1:0] w_decim_read_cache_line;
//     wire   [(C_ACE_DATA_WIDTH*4)-1:0] w_decim_write_cache_line;
//     wire [`CTRL_OUT_SIGNAL_WIDTH-1:0] w_decim_controller_signals;

//     assign w_reserved = 0;
//     assign w_reserved1 = 0;
//     assign w_reserved2 = 0;

//     assign w_control_reg = {w_control_MONEN,    // bit 21
//                             w_control_ONESHOT,  // bit 20
//                             w_control_ADTEN,    // bit 19
//                             w_control_ADLEN,    // bit 18
//                             w_reserved2,        // bit 17 
//                             w_reserved1,        // bit 16
//                             w_control_ADDRFLT,  // bit 15
//                             w_control_ACFLT,    // bit 14
//                             w_control_CRRESP,   // bit 13:9
//                             w_control_FUNC,     // bit 8:5
//                             w_reserved,         // bit 4:1
//                             w_control_EN};      // bit 0

//     wire  		                    w_bram_trigger;
//     wire  		                    w_bram_busy;
//     wire  		                    w_bram_end;
// 	//output wire copy_trigger,
//     wire                     [14:0] w_bram_read_size;
//     wire                     [14:0] w_bram_base_addr;
//     wire [(C_ACE_DATA_WIDTH*4)-1:0] w_bram_data;
// 	// bram ports,
//     wire 	                   	    w_bram_en;
//     wire                      [3:0] w_bram_we;
//     wire                     [14:0] w_bram_addr;
//     wire                     [31:0] w_bram_wrdata;

//     assign bram_clk = ace_aclk;
//     assign bram_rst = ace_aresetn;
//     assign bram_addr = w_bram_addr;
//     assign bram_wrdata = w_bram_wrdata;
//     assign bram_en = w_bram_en;
//     assign bram_we = w_bram_we;
    
//     assign w_bram_read_size = 0;

// //******************************************************************************
// //******************************************************************************

// 	// localparam BURST_LEN = CACHE_LINE_WIDTH_BITS/BUS_WIDTH;

// 	// // Raw data from the configuration port
//     // wire [((C_Config_AXI_DATA_WIDTH/8)*32)-1 : 0] buffer;
//     // wire                               [64-1 : 0] config_port_to_backstabber_liar_crresp;
//     // wire                               [64-1 : 0] config_port_to_backstabber_address_range_begin;
//     // wire                               [64-1 : 0] config_port_to_backstabber_address_range_end;

//     localparam IDLE                     = 0;
//     localparam NON_REPLY_OR_DVM_OP_LAST = 1;
//     localparam DVM_SYNC_MP              = 2;
//     localparam DVM_SYNC_WAIT            = 3;
//     localparam DVM_SYNC_LAST            = 4;
//     localparam DVM_SYNC_READ            = 5;
//     localparam DVM_SYNC_RACK            = 6;
//     localparam DVM_OP_MP                = 7;
//     localparam DVM_OP_WAIT              = 8;
//     localparam REPLY                    = 9; 
//     localparam DEVIL_EN                 = 10; 

//     reg   [4 : 0] snoop_state;
//     assign w_snoop_state = snoop_state;

//     reg [C_ACE_ADDR_WIDTH-1:0]      r_acaddr_snapshot;
//     reg [C_ACE_ACSNOOP_WIDTH-1:0]   r_acsnoop_snapshot;
//     wire [C_ACE_ADDR_WIDTH-1:0]      w_acaddr_snapshot;
//     wire [C_ACE_ACSNOOP_WIDTH-1:0]   w_acsnoop_snapshot;
//     assign w_acaddr_snapshot =  r_acaddr_snapshot;
//     assign w_acsnoop_snapshot = r_acsnoop_snapshot;

//     reg r_trigger_passive_path;
//     reg r_trigger_active_path;
//     reg r_one_shot;

//     // wire [127:0] w_buff; // 4 elements of 16 bytes

//     wire w_trigger_passive_path;
//     wire w_trigger_active_path;
//     wire w_trigger_devil_controller;
//     assign w_trigger_passive_path = r_trigger_passive_path;
//     assign w_trigger_devil_controller = r_trigger_passive_path;
//     assign w_trigger_active_path = r_trigger_active_path;


//     // assign queue_push_condition         = (snoop_state == IDLE) && reply_condition && ~queue_full && crready; //(snoop_state == REPLY) && ~queue_full && crready;
//     // assign queue_pop_condition          = m00_axi_arvalid && m00_axi_arready; // 'm00_axi_arvalid' is '~queue_empty'
// 	// assign lying_condition              = (|config_port_to_backstabber_liar_crresp) &&
// 	//                                       (acaddr >= config_port_to_backstabber_address_range_begin) &&
// 	//                                       (config_port_to_backstabber_address_range_end >= acaddr);

// 	// assign config_port_to_backstabber_liar_crresp         = buffer[0 +: 64];
//     // assign config_port_to_backstabber_address_range_begin = buffer[64 +: 64];
// 	// assign config_port_to_backstabber_address_range_end   = buffer[128 +: 64];

	
    
                       
// //------------------------------------------------------------------------------
// // ACE INTERFACE 
// //------------------------------------------------------------------------------
//     // ACE AC Channel (Snoop)
//     wire                              w_devil_acready;

//     // ACE CD Channel (Snoop data)
//     wire       [C_ACE_DATA_WIDTH-1:0] w_devil_cddata;
//     wire                              w_devil_cdlast;
//     wire                              w_devil_cdvalid;

//     // ACE CR Channel (Snoop response)
//     wire                        [4:0] w_devil_crresp;
//     wire                              w_devil_crvalid;

//     // ACE AR Channel (Read address phase)
//     wire       [C_ACE_ADDR_WIDTH-1:0] w_devil_araddr;
//     wire                        [1:0] w_devil_arbar;
//     wire                        [1:0] w_devil_arburst;
//     wire                        [3:0] w_devil_arcache;
//     wire                        [1:0] w_devil_ardomain;
//     wire                        [5:0] w_devil_arid;
//     wire                        [7:0] w_devil_arlen;
//     wire                              w_devil_arlock;
//     wire                        [2:0] w_devil_arprot;
//     wire                        [3:0] w_devil_arqos;
//     wire                        [3:0] w_devil_arregion;
//     wire                        [2:0] w_devil_arsize;
//     wire                        [3:0] w_devil_arsnoop;
//     wire                       [15:0] w_devil_aruser;
//     wire                              w_devil_arvalid;

//     // ACE R Channel (Read data phase)
//     wire                              w_devil_rack;
//     wire                              w_devil_rready;

//     // ACE AW channel (Write address phase)
//     wire       [C_ACE_ADDR_WIDTH-1:0] w_devil_awaddr;
//     wire                        [1:0] w_devil_awbar;
//     wire                        [1:0] w_devil_awburst;
//     wire                        [3:0] w_devil_awcache;
//     wire                        [1:0] w_devil_awdomain;
//     wire                        [5:0] w_devil_awid;
//     wire                        [7:0] w_devil_awlen;
//     wire                              w_devil_awlock;
//     wire                        [2:0] w_devil_awprot;
//     wire                        [3:0] w_devil_awqos;
//     wire                        [3:0] w_devil_awregion;
//     wire                        [2:0] w_devil_awsize;
//     wire                        [2:0] w_devil_awsnoop;
//     wire                       [15:0] w_devil_awuser;
//     wire                              w_devil_awvalid;

//     // ACE W channel (Write data phase)
//     wire                              w_devil_wack;
//     wire       [C_ACE_DATA_WIDTH-1:0] w_devil_wdata;
//     wire                        [5:0] w_devil_wid;
//     wire                              w_devil_wlast;
//     wire                       [15:0] w_devil_wstrb;
//     wire                              w_devil_wuser;
//     wire                              w_devil_wvalid;

//     // ACE B channel (Write response)
//     wire                              w_devil_bready;

//     assign  w_devil_en = (snoop_state == DEVIL_EN);
    
//     // ACE AC Channel (Snoop)
//     assign acready  =  (~queue_full && ((snoop_state == IDLE) ||
//                        (snoop_state == DVM_SYNC_WAIT) ||
//                        (snoop_state == DVM_OP_WAIT))) ;
    
//     // ACE CD Channel (Snoop data)
//     assign cddata   = w_devil_en ? w_devil_cddata   : 0;  
//     assign cdlast   = w_devil_en ? w_devil_cdlast   : 0;  
//     assign cdvalid  = w_devil_en ? w_devil_cdvalid  : 0;  
    
//     // ACE CR Channel (Snoop response)
//     assign crresp   = w_devil_en ? w_devil_crresp  : 0;
//     assign crvalid  = ((w_devil_crvalid == 1) && (snoop_state == DEVIL_EN) && crready) ||
//                       ((snoop_state == NON_REPLY_OR_DVM_OP_LAST) && crready) ||
//                       ((snoop_state == DVM_SYNC_MP) && crready) ||
//                       ((snoop_state == DVM_OP_MP) && crready) ||
//                       ((snoop_state == DVM_SYNC_LAST) && crready && arready) ||
//                       ((snoop_state == REPLY) && crready);

//     // ACE AR Channel (Read address phase)
//     assign araddr   = w_devil_en ? w_devil_araddr   : 0;
//     assign arbar    = w_devil_en ? w_devil_arbar    : 0;
//     assign arburst  = w_devil_en ? w_devil_arburst  : `INCR; //Should be calculated based on the acaddr inc or wrap?
//     assign arcache  = w_devil_en ? w_devil_arcache  : 4'h3; // Read-Allocate //Refer to page 64 of manual. 
//     assign ardomain = w_devil_en ? w_devil_ardomain : 2'b00;   
//     assign arid     = w_devil_en ? w_devil_arid     : 0;
//     assign arlen    = w_devil_en ? w_devil_arlen    : 7'h0; 
//     assign arlock   = w_devil_en ? w_devil_arlock   : 0;
//     assign arprot   = w_devil_en ? w_devil_arprot   : 3'b011; // [2] Instruction access, [1] Non-secure access, [0] Privileged
//     assign arqos    = w_devil_en ? w_devil_arqos    : 0;
//     assign arregion = w_devil_en ? w_devil_arregion : 0;
//     assign arsize   = w_devil_en ? w_devil_arsize   : 4'b100; //Size of each burst is 16B
//     assign arsnoop  = w_devil_en ? w_devil_arsnoop  : (((snoop_state == DVM_SYNC_LAST) && crready && arready) ? `DVM_COMPLETE : 0);
//     assign aruser   = w_devil_en ? w_devil_aruser   : 0;
//     assign arvalid  = w_devil_en ? w_devil_arvalid  : ((snoop_state == DVM_SYNC_LAST) && crready && arready); 

//     // ACE R Channel (Read data phase)
//     assign rready       = w_devil_en ? w_devil_rready : snoop_state == DVM_SYNC_READ;
//     assign rack         = w_devil_en ? w_devil_rack   : snoop_state == DVM_SYNC_READ;

//     // ACE AW channel (Write address phase)
//     assign awaddr   = w_devil_en ? w_devil_awaddr   : 0;
//     assign awbar    = w_devil_en ? w_devil_awbar    : 0;
//     assign awburst  = w_devil_en ? w_devil_awburst  : 0;  
//     assign awcache  = w_devil_en ? w_devil_awcache  : 0; 
//     assign awdomain = w_devil_en ? w_devil_awdomain : 0; 
//     assign awid     = w_devil_en ? w_devil_awid     : 0;
//     assign awlen    = w_devil_en ? w_devil_awlen    : 0; 
//     assign awlock   = w_devil_en ? w_devil_awlock   : 0;
//     assign awprot   = w_devil_en ? w_devil_awprot   : 0;
//     assign awqos    = w_devil_en ? w_devil_awqos    : 0;
//     assign awregion = w_devil_en ? w_devil_awregion : 0;
//     assign awsize   = w_devil_en ? w_devil_awsize   : 0;
//     assign awsnoop  = w_devil_en ? w_devil_awsnoop  : 0;
//     assign awuser   = w_devil_en ? w_devil_awuser   : 0;
//     assign awvalid  = w_devil_en ? w_devil_awvalid  : 0; 

//     // ACE W channel (Write data phase)
//     assign wdata    = w_devil_en ? w_devil_wdata    : 0;
//     assign wlast    = w_devil_en ? w_devil_wlast    : 0;
//     assign wstrb    = w_devil_en ? w_devil_wstrb    : 0;
//     assign wuser    = w_devil_en ? w_devil_wuser    : 0;
//     assign wvalid   = w_devil_en ? w_devil_wvalid   : 0;
//     assign wack     = w_devil_en ? w_devil_wack     : 0;
//     assign wid      = w_devil_en ? w_devil_wid      : 0;

//     // ACE B channel (Write response)
//     assign bready   = w_devil_en ? w_devil_bready   : 0;

//     assign ac_handshake                   = acready && acvalid;
//     assign r_handshake  = rready && rvalid && rlast;
    
//     assign reply_condition                = ac_handshake && (acsnoop != `DVM_MESSAGE) && lying_condition;
//     assign non_reply_condition            = ac_handshake && (acsnoop != `DVM_MESSAGE) && ~lying_condition;
//     assign dvm_operation_last_condition   = ac_handshake && (acsnoop == `DVM_MESSAGE) && (acaddr[15:12] != 4'b1100) && (acaddr[0] == 0);
//     assign dvm_operation_multi_condition  = ac_handshake && (acsnoop == `DVM_MESSAGE) && (acaddr[15:12] != 4'b1100) && (acaddr[0] == 1);
//     assign dvm_sync_last_condition        = ac_handshake && (acsnoop == `DVM_MESSAGE) && (acaddr[15:12] == 4'b1100) && (acaddr[0] == 0);
//     assign dvm_sync_multi_condition       = ac_handshake && (acsnoop == `DVM_MESSAGE) && (acaddr[15:12] == 4'b1100) && (acaddr[0] == 1);

//     assign debug_snoop_state            = snoop_state;
//     assign debug_devil_active_state     = w_fsm_devil_state_active;
//     assign debug_devil_passive_state    = w_fsm_devil_state;
//     assign debug_devil_controller_state = w_fsm_devil_controller;
//     assign debug_counter                = w_counter;
//     assign debug_delay_reg              = w_delay_reg;
//     assign debug_status                 = w_write_status_reg;
//     assign debug_buff_0                 = w_buff_0;
//     assign debug_buff_1                 = w_buff_1;
//     assign debug_buff_2                 = w_buff_2;
//     assign debug_buff_3                 = w_buff_3;

// 	//main state-machine
// 	always @(posedge ace_aclk)
//     begin
//         if(~ace_aresetn)
//         begin
//             snoop_state <= IDLE;
//             r_trigger_passive_path <= 0; 
//             r_trigger_active_path <= 0; 
//             r_one_shot <= 0;
//             r_acaddr_snapshot <= 0;
//             r_acsnoop_snapshot <= 0;
//         end
//         else if (snoop_state == IDLE)
//         begin
//             if(w_en)
//                 r_one_shot <= 1;
//             else
//                 r_one_shot <= 0;

//             if((acsnoop != `DVM_MESSAGE) && w_en && !w_devil_end && ac_handshake) 
//             begin
//                 r_acaddr_snapshot <= acaddr; // acaddr at the time of the handshake (used by DEVIL_FILTER)
//                 r_acsnoop_snapshot <= acsnoop; // acsnoop at the time of the handshake (used by DEVIL_FILTER)
//                 snoop_state <= DEVIL_EN;
//                 //Force to be mutual exclusive
//                 r_trigger_passive_path <= 1; // Respond to a snoop
//                 r_trigger_active_path <= 0; // Issue a snoop

//             end
//             else if((acsnoop != `DVM_MESSAGE) && w_en && w_external_mode && !r_one_shot) 
//             begin
//                 // snoop_state <= DEVIL_AR_PHASE;
//                 // snoop_state <= DEVIL_AW_PHASE;
//                snoop_state <= DEVIL_EN;
//                //Force to be mutual exclusive
//                r_trigger_passive_path <= 0; // Respond to a snoop
//                r_trigger_active_path <= 1; // Issue a snoop
//             end
//             else if(non_reply_condition || dvm_operation_last_condition)
//                 snoop_state <= NON_REPLY_OR_DVM_OP_LAST;
//             else if (dvm_sync_multi_condition)
//                 snoop_state <= DVM_SYNC_MP;
//             else if (dvm_sync_last_condition)
//                 snoop_state <= DVM_SYNC_LAST;
//             else if (dvm_operation_multi_condition)
//                 snoop_state <= DVM_OP_MP;
//             else if (reply_condition && ~queue_full)
//                 snoop_state <= REPLY;
//             else begin
//                 snoop_state <= snoop_state;
//                 r_trigger_passive_path <= 0; 
//                 r_trigger_active_path <= 0;
//             end
//         end
//         // DEVIL
//         else if (snoop_state == DEVIL_EN) // Wait for devil to finish
//         begin
//             r_trigger_passive_path <= 0; // Clean trigger
//             r_trigger_active_path <= 0; // Clean trigger
//             if (w_end_devil_controller || (w_external_mode && w_end_active_devil)) 
//                 snoop_state <= IDLE;
//             else
//                 snoop_state <= snoop_state;
//         end
//         // Backstabber
//         else if (snoop_state == NON_REPLY_OR_DVM_OP_LAST)
//         begin
//             if (crready)
//                 snoop_state <= IDLE;
//             else
//                 snoop_state <= snoop_state;
//         end
//         else if (snoop_state == DVM_SYNC_MP)
//         begin
//              if (crready)
//                  snoop_state <= DVM_SYNC_WAIT;
//              else
//                  snoop_state <= snoop_state;
//         end
//         else if (snoop_state == DVM_SYNC_WAIT)
//         begin
//              if (ac_handshake)// && (acsnoop == 4'hF))
//                  snoop_state <= DVM_SYNC_LAST;
//              else
//                  snoop_state <= snoop_state;
//         end
//         else if (snoop_state == DVM_SYNC_LAST)
//         begin
//              if (arready && crready)
//                  snoop_state <= DVM_SYNC_READ;
//              else
//                  snoop_state <= snoop_state;
//         end
// //        else if (snoop_state == DVM_SYNC_READ)
// //        begin
// //             if (r_handshake)
// //                 snoop_state <= DVM_SYNC_RACK;
// //             else
// //                 snoop_state <= snoop_state;
// //        end
//         //else if (snoop_state == DVM_SYNC_RACK)
//         else if (snoop_state == DVM_SYNC_READ)
//         begin
//              snoop_state <= IDLE;
//         end
//         else if (snoop_state == DVM_OP_MP)
//         begin
//              if (crready)
//                  snoop_state <= DVM_OP_WAIT;
//              else
//                  snoop_state <= snoop_state;
//         end
//         else if (snoop_state == DVM_OP_WAIT)
//         begin
//              if (ac_handshake)// && (acsnoop == 4'hF))
//                  snoop_state <= NON_REPLY_OR_DVM_OP_LAST;
//              else
//                  snoop_state <= snoop_state;
//         end

//         else if (snoop_state == REPLY)
//         begin
//              if (crready)
//                  snoop_state <= IDLE;
//              else
//                  snoop_state <= snoop_state;
//         end


//     end


//     assign queue_full = 0;

//     // queue #(
//     //     .DATA_SIZE(C_ACE_ADDR_WIDTH),
//     //     .QUEUE_LENGTH(QUEUE_DEPTH)
//     // ) contexts (
//     //     .clock(ace_aclk),
//     //     .reset(~ace_aresetn),
//     //     .higher_threshold('0),
//     //     .valueIn(acaddr),
//     //     .valueInValid(queue_push_condition),
//     //     .consumed(queue_pop_condition),
//     //     .valueOut(read_addr),
//     //     .empty(queue_empty),
//     //     .full(queue_full)
//     // );

//     // Instantiation of Axi Bus Interface Config_AXI
//     // ConfigurationPort # (
//     //     .C_S_AXI_ID_WIDTH(C_Config_AXI_ID_WIDTH),
//     //     .C_S_AXI_DATA_WIDTH(C_Config_AXI_DATA_WIDTH),
//     //     .C_S_AXI_ADDR_WIDTH(C_Config_AXI_ADDR_WIDTH),
//     //     .C_S_AXI_AWUSER_WIDTH(C_Config_AXI_AWUSER_WIDTH),
//     //     .C_S_AXI_ARUSER_WIDTH(C_Config_AXI_ARUSER_WIDTH)
//     // ) configuration_port (
//     //     .S_AXI_ACLK(config_axi_aclk),
//     //     .S_AXI_ARESETN(config_axi_aresetn),
//     //     .S_AXI_AWID(config_axi_awid),
//     //     .S_AXI_AWADDR(config_axi_awaddr),
//     //     .S_AXI_AWLEN(config_axi_awlen),
//     //     .S_AXI_AWSIZE(config_axi_awsize),
//     //     .S_AXI_AWBURST(config_axi_awburst),
//     //     .S_AXI_AWLOCK(config_axi_awlock),
//     //     .S_AXI_AWCACHE(config_axi_awcache),
//     //     .S_AXI_AWPROT(config_axi_awprot),
//     //     .S_AXI_AWQOS(config_axi_awqos),
//     //     .S_AXI_AWREGION(config_axi_awregion),
//     //     .S_AXI_AWUSER(config_axi_awuser),
//     //     .S_AXI_AWVALID(config_axi_awvalid),
//     //     .S_AXI_AWREADY(config_axi_awready),
//     //     .S_AXI_WDATA(config_axi_wdata),
//     //     .S_AXI_WSTRB(config_axi_wstrb),
//     //     .S_AXI_WLAST(config_axi_wlast),
//     //     .S_AXI_WVALID(config_axi_wvalid),
//     //     .S_AXI_WREADY(config_axi_wready),
//     //     .S_AXI_BID(config_axi_bid),
//     //     .S_AXI_BRESP(config_axi_bresp),
//     //     .S_AXI_BVALID(config_axi_bvalid),
//     //     .S_AXI_BREADY(config_axi_bready),
//     //     .S_AXI_ARID(config_axi_arid),
//     //     .S_AXI_ARADDR(config_axi_araddr),
//     //     .S_AXI_ARLEN(config_axi_arlen),
//     //     .S_AXI_ARSIZE(config_axi_arsize),
//     //     .S_AXI_ARBURST(config_axi_arburst),
//     //     .S_AXI_ARLOCK(config_axi_arlock),
//     //     .S_AXI_ARCACHE(config_axi_arcache),
//     //     .S_AXI_ARPROT(config_axi_arprot),
//     //     .S_AXI_ARQOS(config_axi_arqos),
//     //     .S_AXI_ARREGION(config_axi_arregion),
//     //     .S_AXI_ARUSER(config_axi_aruser),
//     //     .S_AXI_ARVALID(config_axi_arvalid),
//     //     .S_AXI_ARREADY(config_axi_arready),
//     //     .S_AXI_RID(config_axi_rid),
//     //     .S_AXI_RDATA(config_axi_rdata),
//     //     .S_AXI_RRESP(config_axi_rresp),
//     //     .S_AXI_RLAST(config_axi_rlast),
//     //     .S_AXI_RVALID(config_axi_rvalid),
//     //     .S_AXI_RREADY(config_axi_rready),
//     //     .memory_out(buffer)
//     // );

//     // Instantiation of devil register file 
//     devil_register_file #(
//         .ADDRESS_WIDTH(C_CONFIG_AXI_ADDR_WIDTH) 
//     )devil_register_file_inst(
//     .i_clk(config_axi_aclk),
//     .i_rst_n(config_axi_aresetn),
//     .i_awvalid(config_axi_awvalid),
//     .o_awready(config_axi_awready),
//     .i_awid(0),
//     .i_awaddr(config_axi_awaddr),
//     .i_awprot(config_axi_awprot),
//     .i_wvalid(config_axi_wvalid),
//     .o_wready(config_axi_wready),
//     .i_wdata(config_axi_wdata),
//     .i_wstrb(config_axi_wstrb),
//     .o_bvalid(config_axi_bvalid),
//     .i_bready(config_axi_bready),
//     .o_bresp(config_axi_bresp),
//     .i_arvalid(config_axi_arvalid),
//     .o_arready(config_axi_arready),
//     .i_arid(0),
//     .i_araddr(config_axi_araddr),
//     .i_arprot(config_axi_arprot),
//     .o_rvalid(config_axi_rvalid),
//     .i_rready(config_axi_rready),
//     .o_rdata(config_axi_rdata),
//     .o_rresp(config_axi_rresp),
//     .o_control_EN(w_control_EN),
//     .o_control_FUNC(w_control_FUNC),
//     .o_control_CRRESP(w_control_CRRESP),
//     .o_control_ACFLT(w_control_ACFLT),
//     .o_control_ADDRFLT(w_control_ADDRFLT),
//     .o_control_ADLEN(w_control_ADLEN),
//     .o_control_ADTEN(w_control_ADTEN),
//     .o_control_ONESHOT(w_control_ONESHOT),
//     .o_control_MONEN(w_control_MONEN),
//     .o_control_CMD(w_control_CMD),
//     .o_control_STENDEN(w_control_STENDEN),
//     .o_control_SNEAKEN(w_control_SNEAKEN),
//     .o_control_REREADSEN(w_control_REREADSEN),
//     .o_control_BFX_EN(w_control_BFX_EN),
//     .i_status_Reserved_hw_set(0),
//     .i_status_BUSY_hw_set(w_devil_busy),
//     .i_status_BUSY_hw_clear(~w_devil_busy),
//     .i_status_DEANON_COUNT(w_deanon_counter),
//     .i_status_BFX_READY(w_status_BFX_READY),
//     .i_status_BFX_BURNED(w_status_BFX_BURNED),
//     .o_delay_data(w_delay_reg),
//     .o_acsnoop_type(w_acsnoop_reg[3:0]),
//     .o_base_addr_Data(w_base_addr_reg),
//     .o_mem_size_Data(w_addr_size_reg),
//     .o_arsnoop_Data(w_arsnoop_Data),
//     .o_l_araddr_Data(w_l_araddr_Data),
//     .o_h_araddr_Data(w_h_araddr_Data),
//     .o_awsnoop_Data(w_awsnoop_Data),
//     .o_l_awaddr_Data(w_l_awaddr_Data),
//     .o_h_awaddr_Data(w_h_awaddr_Data),
//     // Cache line data (Read)
//      .i_rdata_0_data(w_read_cache_line[31+32*0:0+32*0]),
//      .i_rdata_1_data(w_read_cache_line[31+32*1:0+32*1]),
//      .i_rdata_2_data(w_read_cache_line[31+32*2:0+32*2]),
//      .i_rdata_3_data(w_read_cache_line[31+32*3:0+32*3]),
//      .i_rdata_4_data(w_read_cache_line[31+32*4:0+32*4]),
//      .i_rdata_5_data(w_read_cache_line[31+32*5:0+32*5]),
//      .i_rdata_6_data(w_read_cache_line[31+32*6:0+32*6]),
//      .i_rdata_7_data(w_read_cache_line[31+32*7:0+32*7]),
//      .i_rdata_8_data(w_read_cache_line[31+32*8:0+32*8]),
//      .i_rdata_9_data(w_read_cache_line[31+32*9:0+32*9]),
//     .i_rdata_10_data(w_read_cache_line[31+32*10:0+32*10]),
//     .i_rdata_11_data(w_read_cache_line[31+32*11:0+32*11]),
//     .i_rdata_12_data(w_read_cache_line[31+32*12:0+32*12]),
//     .i_rdata_13_data(w_read_cache_line[31+32*13:0+32*13]),
//     .i_rdata_14_data(w_read_cache_line[31+32*14:0+32*14]),
//     .i_rdata_15_data(w_read_cache_line[31+32*15:0+32*15]),
//     // Cache line data (Write)
//      .o_wdata_0_data(w_write_cache_line[31+32*0:0+32*0]),
//      .o_wdata_1_data(w_write_cache_line[31+32*1:0+32*1]),
//      .o_wdata_2_data(w_write_cache_line[31+32*2:0+32*2]),
//      .o_wdata_3_data(w_write_cache_line[31+32*3:0+32*3]),
//      .o_wdata_4_data(w_write_cache_line[31+32*4:0+32*4]),
//      .o_wdata_5_data(w_write_cache_line[31+32*5:0+32*5]),
//      .o_wdata_6_data(w_write_cache_line[31+32*6:0+32*6]),
//      .o_wdata_7_data(w_write_cache_line[31+32*7:0+32*7]),
//      .o_wdata_8_data(w_write_cache_line[31+32*8:0+32*8]),
//      .o_wdata_9_data(w_write_cache_line[31+32*9:0+32*9]),
//     .o_wdata_10_data(w_write_cache_line[31+32*10:0+32*10]),
//     .o_wdata_11_data(w_write_cache_line[31+32*11:0+32*11]),
//     .o_wdata_12_data(w_write_cache_line[31+32*12:0+32*12]),
//     .o_wdata_13_data(w_write_cache_line[31+32*13:0+32*13]),
//     .o_wdata_14_data(w_write_cache_line[31+32*14:0+32*14]),
//     .o_wdata_15_data(w_write_cache_line[31+32*15:0+32*15]),
//     // Pattern to search 
//      .o_start_pattern_0_data(w_write_cache_line_start_pattern[31+32*0:0+32*0]),
//      .o_start_pattern_1_data(w_write_cache_line_start_pattern[31+32*1:0+32*1]),
//      .o_start_pattern_2_data(w_write_cache_line_start_pattern[31+32*2:0+32*2]),
//      .o_start_pattern_3_data(w_write_cache_line_start_pattern[31+32*3:0+32*3]),
//      .o_start_pattern_4_data(w_write_cache_line_start_pattern[31+32*4:0+32*4]),
//      .o_start_pattern_5_data(w_write_cache_line_start_pattern[31+32*5:0+32*5]),
//      .o_start_pattern_6_data(w_write_cache_line_start_pattern[31+32*6:0+32*6]),
//      .o_start_pattern_7_data(w_write_cache_line_start_pattern[31+32*7:0+32*7]),
//      .o_start_pattern_8_data(w_write_cache_line_start_pattern[31+32*8:0+32*8]),
//      .o_start_pattern_9_data(w_write_cache_line_start_pattern[31+32*9:0+32*9]),
//     .o_start_pattern_10_data(w_write_cache_line_start_pattern[31+32*10:0+32*10]),
//     .o_start_pattern_11_data(w_write_cache_line_start_pattern[31+32*11:0+32*11]),
//     .o_start_pattern_12_data(w_write_cache_line_start_pattern[31+32*12:0+32*12]),
//     .o_start_pattern_13_data(w_write_cache_line_start_pattern[31+32*13:0+32*13]),
//     .o_start_pattern_14_data(w_write_cache_line_start_pattern[31+32*14:0+32*14]),
//     .o_start_pattern_15_data(w_write_cache_line_start_pattern[31+32*15:0+32*15]),
//     // Pattern Size
//     .o_start_pattern_size_data(w_start_pattern_size_data),
//     .o_word_index_data(w_word_index),
//      .o_end_pattern_0_data(w_write_cache_line_end_pattern[31+32*0:0+32*0]),
//      .o_end_pattern_1_data(w_write_cache_line_end_pattern[31+32*1:0+32*1]),
//      .o_end_pattern_2_data(w_write_cache_line_end_pattern[31+32*2:0+32*2]),
//      .o_end_pattern_3_data(w_write_cache_line_end_pattern[31+32*3:0+32*3]),
//      .o_end_pattern_4_data(w_write_cache_line_end_pattern[31+32*4:0+32*4]),
//      .o_end_pattern_5_data(w_write_cache_line_end_pattern[31+32*5:0+32*5]),
//      .o_end_pattern_6_data(w_write_cache_line_end_pattern[31+32*6:0+32*6]),
//      .o_end_pattern_7_data(w_write_cache_line_end_pattern[31+32*7:0+32*7]),
//      .o_end_pattern_8_data(w_write_cache_line_end_pattern[31+32*8:0+32*8]),
//      .o_end_pattern_9_data(w_write_cache_line_end_pattern[31+32*9:0+32*9]),
//     .o_end_pattern_10_data(w_write_cache_line_end_pattern[31+32*10:0+32*10]),
//     .o_end_pattern_11_data(w_write_cache_line_end_pattern[31+32*11:0+32*11]),
//     .o_end_pattern_12_data(w_write_cache_line_end_pattern[31+32*12:0+32*12]),
//     .o_end_pattern_13_data(w_write_cache_line_end_pattern[31+32*13:0+32*13]),
//     .o_end_pattern_14_data(w_write_cache_line_end_pattern[31+32*14:0+32*14]),
//     .o_end_pattern_15_data(w_write_cache_line_end_pattern[31+32*15:0+32*15]),
//     .o_end_pattern_size_data(w_end_pattern_size_data),
//     .i_deanon_addr_data(w_output_addr),
//     .o_sneak_target_snoop_data(w_sneak_target_snoop_data),
//     .o_sneak_target_addr_data(w_sneak_target_addr_data),
//     .o_sneak_target_size_data(w_sneak_target_size_data),
//     .o_sneak_addr_data(w_sneak_addr_data),
//     .o_sneak_snoop_data(w_sneak_snoop_data),
//     .o_bfx_read_offset_data(w_bfx_read_offset)

//     );

  

//     // Instantiation of devil-controller module
//     devil_controller #(
// 		.C_S_AXI_DATA_WIDTH(C_CONFIG_AXI_DATA_WIDTH),
//         .C_ACE_DATA_WIDTH(C_ACE_DATA_WIDTH),
//         .C_ACE_ADDR_WIDTH(C_ACE_ADDR_WIDTH),
//         .C_ACE_ACSNOOP_WIDTH(C_ACE_ACSNOOP_WIDTH),
//         .CTRL_OUT_SIGNAL_WIDTH(`CTRL_OUT_SIGNAL_WIDTH),
//         .mi_read_req_t     ( bfx_mi_pkg::mi_read_req_t    ),
//         .mi_read_resp_t    ( bfx_mi_pkg::mi_read_resp_t   ),
//         .mi_ar_chan_t      ( bfx_mi_pkg::mi_ar_chan_t     ),
//         .mi_r_chan_t       ( bfx_mi_pkg::mi_r_chan_t      ),
//         .mi_write_req_t    ( bfx_mi_pkg::mi_write_req_t   ),
//         .mi_write_data_t   ( bfx_mi_pkg::mi_write_data_t  ),
//         .mi_write_resp_t   ( bfx_mi_pkg::mi_write_resp_t  ),
//         .mi_aw_chan_t      ( bfx_mi_pkg::mi_aw_chan_t     ),
//         .mi_w_chan_t       ( bfx_mi_pkg::mi_w_chan_t      ),
//         .mi_b_chan_t       ( bfx_mi_pkg::mi_b_chan_t      ),
//         .ci_read_req_t     ( bfx_ci_pkg::ci_read_req_t    ),
//         .ci_read_resp_t    ( bfx_ci_pkg::ci_read_resp_t   ),
//         .acaddr_t          ( bfx_ci_pkg::acaddr_t         ),
//         .addr_t            ( bfx_mi_pkg::addr_t           ),
//         .cache_line_t      ( bfx_pkg::cache_line_t        )
//     ) i_devil_controller(
//         .ace_aclk   (ace_aclk),
//         .ace_aresetn(ace_aresetn),
//         .i_en(w_en),
//         .i_cmd(w_control_CMD),
//         .i_trigger(w_trigger_devil_controller),
//         .i_acaddr_snapshot(w_acaddr_snapshot),
//         .i_acsnoop_snapshot(w_acsnoop_snapshot),
//         .o_fsm_devil_controller(w_fsm_devil_controller), 
//         .o_end_devil_controller(w_end_devil_controller),
        
//         // Internal Signals, from devil to devil controller  
//         .i_end_active_devil(w_end_active_devil),
//         .i_active_devil_busy(w_active_devil_busy),
//         .i_end_passive_devil(w_devil_end),
//         .i_end_reply(w_devil_reply),
//         .i_cache_line_active_devil(w_cache_line_from_devil),
//         .o_cache_line_active_devil(w_cache_line_active_devil),
//         .o_cache_line_passive_devil(w_cache_line_passive_devil),
//         .o_internal_adl_en(w_internal_adl_en),
//         .o_internal_adt_en(w_internal_adt_en),
//         .o_trigger_active(w_trigger_active_from_ctrl),
//         .i_active_r_phase(w_active_r_phase),

//         // External Signals, from register file
//         .i_external_cache_line(w_write_cache_line),
//         .i_external_cache_line_start_pattern(w_write_cache_line_start_pattern),
//         .i_external_cache_line_end_pattern(w_write_cache_line_end_pattern),
//         .i_external_arsnoop_Data(w_arsnoop_Data[3:0]),
//         .i_external_awsnoop_Data(w_awsnoop_Data[2:0]),
//         .i_external_l_araddr_Data(w_l_araddr_Data),
//         .i_external_l_awaddr_Data(w_l_awaddr_Data),
//         .i_start_pattern_size(w_start_pattern_size_data[4:0]),
//         .i_end_pattern_size(w_end_pattern_size_data[4:0]),
//         .i_word_index(w_word_index),
//         .i_delay_reg(w_delay_reg),
//         .i_stenden(w_control_STENDEN),
//         .i_control_reg(w_control_reg),
//         .i_base_addr_reg(w_base_addr_reg),
//         .i_addr_size_reg(w_addr_size_reg),
//         .o_deanon_counter(w_deanon_counter),
//         .o_output_addr(w_output_addr),
//         .i_sneak_target_snoop(w_sneak_target_snoop_data),
//         .i_sneak_target_addr(w_sneak_target_addr_data),
//         .i_sneak_target_size(w_sneak_target_size_data),
//         .i_sneak_addr(w_sneak_addr_data),
//         .i_sneak_snoop(w_sneak_snoop_data[3:0]),
//         .i_sneak_en(w_control_SNEAKEN),
//         .i_redirect_reads_en(w_control_REREADSEN),  
//         .o_status_BFX_READY(w_status_BFX_READY),
//         .o_status_BFX_BURNED(w_status_BFX_BURNED),
//         .i_signature_0(w_write_cache_line_start_pattern[31+32*0:0+32*0]),
//         .i_signature_1(w_write_cache_line_start_pattern[31+32*1:0+32*1]),
//         .i_signature_2(w_write_cache_line_start_pattern[31+32*2:0+32*2]),
//         .i_signature_3(w_write_cache_line_start_pattern[31+32*3:0+32*3]),
//         .i_control_BFX_EN(w_control_BFX_EN),
//         .i_bfx_read_offset(w_bfx_read_offset),
//         .i_l_araddr(w_l_araddr_Data),
//         .i_h_araddr(w_h_araddr_Data),

//         // axi_full_decim signals
//         .i_decim_end(w_decim_end),
//         .o_decim_trigger(w_decim_trigger),
//         .o_decim_func(w_decim_func),
//         .o_decim_read_en(w_decim_read_en),
//         .o_decim_write_en(w_decim_write_en),
//         .i_decim_read_cache_line(w_decim_read_cache_line),
//         .o_decim_write_cache_line(w_decim_write_cache_line),
//         .o_decim_controller_signals(w_decim_controller_signals),

//         // Internal Signals, from devil controller to BRAM
//         .o_trigger_bram_write(w_bram_trigger),
// 	    .o_bram_addr(w_bram_base_addr),
// 	    .o_bram_data(w_bram_data),
//         .i_bram_end(w_bram_end),

//         // Internal Signals, from devil controller to devil passive
//         .o_reply_type(w_reply_type),
//         .o_controller_signals(w_signals_from_controller),

//         //****************************** Memory Interface  *********************
//         // Output - Read Request
//         .read_req_ready_i   ( read_req_ready    ),
//         .read_req_valid_o   ( read_req_valid    ),
//         .read_req_o         ( read_req          ),
//         // Input - Read Response (Including Data)
//         .read_resp_ready_o  ( read_resp_ready   ),
//         .read_resp_valid_i  ( read_resp_valid   ),
//         .read_resp_i        ( read_resp         ),
//         // Output - Write Request
//         .write_req_ready_i  ( write_req_ready   ),
//         .write_req_valid_o  ( write_req_valid   ),
//         .write_req_o        ( write_req         ),
//         // Output - Write Data
//         .write_data_ready_i ( write_data_ready  ),
//         .write_data_valid_o ( write_data_valid  ),
//         .write_data_o       ( write_data        ),
//         // Input - Write Response
//         .write_resp_ready_o ( write_resp_ready  ),
//         .write_resp_valid_i ( write_resp_valid  ),
//         .write_resp_i       ( write_resp        ),

//         //****************************** Coherent Interface  *******************
//         // Output [<devil_controller> 2 <cohereny_interface>] - Snoop Request
//         .brn_req_ready_i    ( ci_read_req_ready ),
//         .brn_req_valid_o    ( ci_read_req_valid ),
//         .brn_req_o          ( ci_read_req       ),
//         // Input [<cohereny_interface> 2 <devil_controller>] - Snoop Response 
//         .brn_resp_ready_o   ( ci_read_resp_ready),
//         .brn_resp_valid_i   ( ci_read_resp_valid),
//         .brn_resp_i         ( ci_read_resp      )

//     );


//     // Instantiation Active devil module
//     // active_devil #(
// 	// 	.C_S_AXI_DATA_WIDTH(C_M01_AXI_DECIM_DATA_WIDTH),
//     //     .C_ACE_DATA_WIDTH(C_ACE_DATA_WIDTH),
//     //     .C_ACE_ADDR_WIDTH(C_ACE_ADDR_WIDTH),
//     //     .CTRL_IN_SIGNAL_WIDTH(`CTRL_OUT_SIGNAL_WIDTH)
//     // ) axi_full_decim_inst(
//     //     .ace_aclk(ace_aclk),
//     //     .ace_aresetn(ace_aresetn),
//     //     // ACE AR Channel (Read address phase)
//     //     .o_araddr       (m01_axi_decim_araddr),
//     //     .o_arbar        (),
//     //     .o_arburst      (m01_axi_decim_arburst),
//     //     .o_arcache      (m01_axi_decim_arcache),
//     //     .o_ardomain     (),
//     //     .o_arid         (m01_axi_decim_arid),
//     //     .o_arlen        (m01_axi_decim_arlen),
//     //     .o_arlock       (m01_axi_decim_arlock),
//     //     .o_arprot       (m01_axi_decim_arprot),
//     //     .o_arqos        (m01_axi_decim_arqos),
//     //     .i_arready      (m01_axi_decim_arready),
//     //     .o_arregion     (),
//     //     .o_arsize       (m01_axi_decim_arsize),
//     //     .o_arsnoop      (),
//     //     .o_aruser       (m01_axi_decim_aruser),
//     //     .o_arvalid      (m01_axi_decim_arvalid),
//     //     // ACE R Channel (Read data phase)
//     //     .o_rack         (),
//     //     .i_rdata        (m01_axi_decim_rdata),
//     //     .i_rid          (m01_axi_decim_rid),
//     //     .i_rlast        (m01_axi_decim_rlast),
//     //     .o_rready       (m01_axi_decim_rready),
//     //     .i_rresp        (m01_axi_decim_rresp),
//     //     .i_ruser        (m01_axi_decim_ruser),
//     //     .i_rvalid       (m01_axi_decim_rvalid),
//     //     // ACE AW channel (Write address phase)
//     //     .o_awaddr       (m01_axi_decim_awaddr),
//     //     .o_awbar        (),
//     //     .o_awburst      (m01_axi_decim_awburst),
//     //     .o_awcache      (m01_axi_decim_awcache),
//     //     .o_awdomain     (),
//     //     .o_awid         (m01_axi_decim_awid),
//     //     .o_awlen        (m01_axi_decim_awlen),
//     //     .o_awlock       (m01_axi_decim_awlock),
//     //     .o_awprot       (m01_axi_decim_awprot),
//     //     .o_awqos        (m01_axi_decim_awqos),
//     //     .i_awready      (m01_axi_decim_awready),
//     //     .o_awregion     (),
//     //     .o_awsize       (),
//     //     .o_awsnoop      (),
//     //     .o_awuser       (m01_axi_decim_awuser),
//     //     .o_awvalid      (m01_axi_decim_awvalid),
//     //     // ACE W channel (Write data phase)
//     //     .o_wack         (),
//     //     .o_wdata        (m01_axi_decim_wdata),
//     //     .o_wid          (),
//     //     .o_wlast        (m01_axi_decim_wlast),
//     //     .i_wready       (m01_axi_decim_wready),
//     //     .o_wstrb        (m01_axi_decim_wstrb),
//     //     .o_wuser        (m01_axi_decim_wuser),
//     //     .o_wvalid       (m01_axi_decim_wvalid),
//     //     // ACE B channel (Write response)
//     //     .i_bid          (m01_axi_decim_bid),
//     //     .o_bready       (m01_axi_decim_bready),
//     //     .i_bresp        (m01_axi_decim_bresp),
//     //     .i_buser        (m01_axi_decim_buser),
//     //     .i_bvalid       (m01_axi_decim_bvalid),


//     //     // Internal Signals, from Devil Control to Devil Active
//     //     .o_end              (w_decim_end),  
//     //     .i_trigger_active   (w_decim_trigger),
//     //     .i_func             (w_decim_func),
//     //     .i_trigger_from_ctr (w_decim_trigger),
//     //     .i_internal_adl_en  (w_decim_read_en),
//     //     .i_internal_adt_en  (w_decim_write_en),

//     //     // Internal Signals, from devil controller to devil passive
//     //     .i_controller_signals(w_decim_controller_signals),

//     //     // Internal Signals, Controller In/Out Cache Line
//     //     .o_cache_line(w_decim_read_cache_line),       
//     //     .i_cache_line(w_decim_write_cache_line),

//     //     // Signals not needed
//     //     .o_r_phase(),
//     //     .o_busy(), 
//     //     .o_reply(),
//     //     .i_acvalid(0),
//     //     .i_snoop_state(0),
//     //     .o_fsm_devil_state_active(),
//     //     .i_control_reg(0),
//     //     .i_read_status_reg(0), 
//     //     .i_delay_reg(0),
//     //     .i_acsnoop_reg(0),
//     //     .i_base_addr_reg(0),
//     //     .i_addr_size_reg(0),
//     //     .i_acaddr_snapshot(0),
//     //     .i_acsnoop_snapshot(0),
//     //     .i_trigger_from_passive(0),
//     //     .i_internal_araddr(0),
//     //     .i_external_araddr(0),
//     //     .i_internal_arsnoop(0),
//     //     .i_external_arsnoop(0),
//     //     .i_internal_awaddr(0),
//     //     .i_external_awaddr(0),
//     //     .i_internal_awsnoop(0),
//     //     .i_external_awsnoop(0),
//     //     .i_internal_ardomain(0),
//     //     .i_external_ardomain(0)
//     // );  

//     // Instantiation of devil-in-fpgs module
//     // devil_in_fpga #(
// 	// 	.C_S_AXI_DATA_WIDTH(C_CONFIG_AXI_DATA_WIDTH),
//     //     .C_ACE_DATA_WIDTH(C_ACE_DATA_WIDTH),
//     //     .C_ACE_ADDR_WIDTH(C_ACE_ADDR_WIDTH),
//     //     .CTRL_IN_SIGNAL_WIDTH(`CTRL_OUT_SIGNAL_WIDTH), // width changed, I Devil <-> O Controller
//     //     .DEVIL_EN(DEVIL_EN)
//     // ) devil_in_fpga_inst(
//     //     .ace_aclk(ace_aclk),
//     //     .ace_aresetn(ace_aresetn),
//     //     // ACE AC Channel (Snoop)
//     //     .i_acaddr(acaddr),
//     //     .i_acprot(acprot),
//     //     .o_acready(w_devil_acready),
//     //     .i_acsnoop(acsnoop),
//     //     .i_acvalid(acvalid),
//     //     // ACE CD Channel (Snoop data)
//     //     .o_cddata(w_devil_cddata),
//     //     .o_cdlast(w_devil_cdlast),
//     //     .i_cdready(cdready),
//     //     .o_cdvalid(w_devil_cdvalid),
//     //     // ACE CR Channel (Snoop response)
//     //     .i_crready(crready),
//     //     .o_crresp(w_devil_crresp),
//     //     .o_crvalid(w_devil_crvalid),
//     //     // ACE AR Channel (Read address phase)
//     //     .o_araddr(w_devil_araddr),
//     //     .o_arbar(w_devil_arbar),
//     //     .o_arburst(w_devil_arburst),
//     //     .o_arcache(w_devil_arcache),
//     //     .o_ardomain(w_devil_ardomain),
//     //     .o_arid(w_devil_arid),
//     //     .o_arlen(w_devil_arlen),
//     //     .o_arlock(w_devil_arlock),
//     //     .o_arprot(w_devil_arprot),
//     //     .o_arqos(w_devil_arqos),
//     //     .i_arready(arready),
//     //     .o_arregion(w_devil_arregion),
//     //     .o_arsize(w_devil_arsize),
//     //     .o_arsnoop(w_devil_arsnoop),
//     //     .o_aruser(w_devil_aruser),
//     //     .o_arvalid(w_devil_arvalid),
//     //     // ACE R Channel (Read data phase)
//     //     .o_rack(w_devil_rack),
//     //     .i_rdata(rdata),
//     //     .i_rid(rid),
//     //     .i_rlast(rlast),
//     //     .o_rready(w_devil_rready),
//     //     .i_rresp(rresp),
//     //     .i_ruser(ruser),
//     //     .i_rvalid(rvalid),
//     //     // ACE AW channel (Write address phase)
//     //     .o_awaddr(w_devil_awaddr),
//     //     .o_awbar(w_devil_awbar),
//     //     .o_awburst(w_devil_awburst),
//     //     .o_awcache(w_devil_awcache),
//     //     .o_awdomain(w_devil_awdomain),
//     //     .o_awid(w_devil_awid),
//     //     .o_awlen(w_devil_awlen),
//     //     .o_awlock(w_devil_awlock),
//     //     .o_awprot(w_devil_awprot),
//     //     .o_awqos(w_devil_awqos),
//     //     .i_awready(awready),
//     //     .o_awregion(w_devil_awregion),
//     //     .o_awsize(w_devil_awsize),
//     //     .o_awsnoop(w_devil_awsnoop),
//     //     .o_awuser(w_devil_awuser),
//     //     .o_awvalid(w_devil_awvalid),
//     //     // ACE W channel (Write data phase)
//     //     .o_wack(w_devil_wack),
//     //     .o_wdata(w_devil_wdata),
//     //     .o_wid(w_devil_wid),
//     //     .o_wlast(w_devil_wlast),
//     //     .i_wready(wready),
//     //     .o_wstrb(w_devil_wstrb),
//     //     .o_wuser(w_devil_wuser),
//     //     .o_wvalid(w_devil_wvalid),
//     //     // ACE B channel (Write response)
//     //     .i_bid(bid),
//     //     .o_bready(w_devil_bready),
//     //     .i_bresp(bresp),
//     //     .i_buser(buser),
//     //     .i_bvalid(bvalid),

//     //     // Internal Signals, from devil controller to devil passive
//     //     .i_controller_signals(w_signals_from_controller),
//     //     .i_trigger_from_ctr(w_trigger_active_from_ctrl),
//     //     .i_reply_type(w_reply_type),

//     //     // Internal Signals, from devil passive to devil controller
//     //     .i_internal_adl_en(w_internal_adl_en),
//     //     .i_internal_adt_en(w_internal_adt_en),
//     //     .i_trigger_active((w_trigger_active_from_ctrl || w_trigger_active_path)),
//     //     .o_active_r_phase(w_active_r_phase),

//     //     .i_snoop_state(w_snoop_state),
//     //     .o_fsm_devil_state(w_fsm_devil_state),
//     //     .o_fsm_devil_state_active(w_fsm_devil_state_active),
//     //     .i_control_reg(w_control_reg),
//     //     .i_read_status_reg(w_read_status_reg), // The Value that User Writes to Status Reg
//     //     .o_write_status_reg(w_write_status_reg), // The Value that the this IP Writes to Status Reg 
//     //     .i_delay_reg(w_delay_reg),
//     //     .i_acsnoop_reg(w_acsnoop_reg),
//     //     .i_base_addr_reg(w_base_addr_reg),
//     //     .i_addr_size_reg(w_addr_size_reg),
//     //     .o_end_passive(w_devil_end),
//     //     .i_trigger_passive(w_trigger_passive_path),
//     //     .o_reply(w_devil_reply),
//     //     .o_busy_passive(w_devil_busy),
//     //     .i_acaddr_snapshot(w_acaddr_snapshot),
//     //     .i_acsnoop_snapshot(w_acsnoop_snapshot),
//     //     .i_external_araddr({w_h_araddr_Data[11:0], w_l_araddr_Data}),
//     //     .i_external_arsnoop(w_arsnoop_Data[3:0]),
//     //     .i_external_awaddr({w_h_awaddr_Data[11:0], w_l_awaddr_Data}),
//     //     .i_external_awsnoop(w_awsnoop_Data[2:0]),
//     //     .o_cache_line(w_read_cache_line),
//     //     .i_external_cache_line(w_write_cache_line),
//     //     .o_external_mode(w_external_mode),
//     //     .o_end_active(w_end_active_devil),
//     //     .o_busy_active(w_active_devil_busy),
//     //     .o_devil_cache_line(w_cache_line_from_devil),
//     //     .i_cache_line_active_devil(w_cache_line_active_devil),
//     //     .i_cache_line_passive_devil(w_cache_line_passive_devil),
//     //     .o_counter(w_counter) // test porpuses
//     // );

//     // // Instantiation of bram_interface module
//     // bram_interface bram_interface_inst(
//     //     .S_AXI_ACLK(ace_aclk),
//     //     .S_AXI_ARESETN(ace_aresetn),
//     //     // control signals
//     //     .i_trigger(w_bram_trigger),
//     //     .o_busy(w_bram_busy),
//     //     .o_end(w_bram_end),
//     //     //output wire copy_trigger,
//     //     .i_read_size(w_bram_read_size),
//     //     .i_base_addr(w_bram_base_addr),
//     //     .i_wrdata(w_bram_data),
//     //     // bram ports,
//     //     .o_bram_en(w_bram_en),
//     //     .o_bram_we(w_bram_we),
//     //     .o_bram_addr(w_bram_addr),
//     //     .o_bram_wrdata(w_bram_wrdata)
//     // );

endmodule
