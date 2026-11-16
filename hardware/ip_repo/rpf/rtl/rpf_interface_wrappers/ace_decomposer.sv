// Description: This module decomposes a AXI SystemVerilog interface with the all
// the AXI signals in a bundle into its individual signals. This helps higly 
// complex modules with several interfaces to be easily connected to each other.

module ace_decomposer #(
    parameter int ADDR_WIDTH    = 32,
    parameter int DATA_WIDTH    = 32,
    parameter int ID_WIDTH      = 16, 
    parameter int USER_WIDTH    = 1,
    parameter type addr_t       = logic [ADDR_WIDTH-1:0],
    parameter type data_t       = logic [DATA_WIDTH-1:0],
    parameter type id_t         = logic [ID_WIDTH-1:0], 
    parameter type user_t       = logic [USER_WIDTH-1:0], 
    parameter type strb_t       = logic [DATA_WIDTH/8-1:0],
    parameter type prot_t       = logic,
    parameter type resp_t       = logic,
    parameter type burst_t      = logic,
    parameter type cache_t      = logic,
    parameter type len_t        = logic,
    parameter type size_t       = logic,
    parameter type qos_t        = logic,
    parameter type region_t     = logic,
    parameter type arsnoop_t    = logic,
    parameter type awsnoop_t    = logic,
    parameter type acsnoop_t    = logic,
    parameter type acprot_t     = logic,
    parameter type crresp_t     = logic,
    parameter type bar_t        = logic,
    parameter type domain_t     = logic,
    parameter type rresp_t      = logic

) (
    // Input - Interface Composed
    rpf_ace_if.slave sif,

    // Output - Interface Decomposed
    // AC Channel
    input  addr_t       ace_acaddr,
    input  prot_t       ace_acprot,
    output logic        ace_acready,
    input  acsnoop_t    ace_acsnoop,
    input  logic        ace_acvalid,
    // CR Channel
    input  logic        ace_crready,
    output crresp_t     ace_crresp,
    output logic        ace_crvalid,
    // CD Channel
    output data_t       ace_cddata,
    output logic        ace_cdlast,
    input  logic        ace_cdready,
    output logic        ace_cdvalid,
    // AR Channel
    output addr_t       ace_araddr,
    output bar_t        ace_arbar,
    output burst_t      ace_arburst,
    output cache_t      ace_arcache,
    output domain_t     ace_ardomain,
    output id_t         ace_arid,
    output len_t        ace_arlen,
    output logic        ace_arlock,
    output prot_t       ace_arprot,
    output qos_t        ace_arqos,
    input  logic        ace_arready,
    output region_t     ace_arregion,
    output size_t       ace_arsize,
    output arsnoop_t    ace_arsnoop,
    output user_t       ace_aruser,
    output logic        ace_arvalid,
    // AW Channel
    output addr_t       ace_awaddr,
    output bar_t        ace_awbar,
    output burst_t      ace_awburst,
    output cache_t      ace_awcache,
    output domain_t     ace_awdomain,
    output id_t         ace_awid,
    output len_t        ace_awlen,
    output logic        ace_awlock,
    output prot_t       ace_awprot,
    output qos_t        ace_awqos,
    input  logic        ace_awready,
    output region_t     ace_awregion,
    output size_t       ace_awsize,
    output awsnoop_t    ace_awsnoop,
    output user_t       ace_awuser,
    output logic        ace_awvalid,
    // B Channel
    input  id_t         ace_bid,
    output logic        ace_bready,
    input  resp_t       ace_bresp,
    input  logic        ace_buser,
    input  logic        ace_bvalid,
    // R Channel
    output logic        ace_rack,
    input  data_t       ace_rdata,
    input  id_t         ace_rid,
    input  logic        ace_rlast,
    output logic        ace_rready,
    input  rresp_t      ace_rresp,
    input  logic        ace_ruser,
    input  logic        ace_rvalid,
    // W Channel
    output logic        ace_wack,
    output data_t       ace_wdata,
    output id_t         ace_wid,
    output logic        ace_wlast,
    input  logic        ace_wready,
    output strb_t       ace_wstrb,
    output logic        ace_wuser,
    output logic        ace_wvalid
);

    // AR Channel --------------------------------------------------------------
    assign ace_araddr   = sif.ar_chan.araddr;
    assign ace_arbar    = sif.ar_chan.arbar;
    assign ace_arburst  = sif.ar_chan.arburst;
    assign ace_arcache  = sif.ar_chan.arcache;
    assign ace_ardomain = sif.ar_chan.ardomain;
    assign ace_arid     = sif.ar_chan.arid;
    assign ace_arlen    = sif.ar_chan.arlen;
    assign ace_arlock   = sif.ar_chan.arlock;
    assign ace_arprot   = sif.ar_chan.arprot;
    assign ace_arqos    = sif.ar_chan.arqos;
    assign ace_arregion = sif.ar_chan.arregion;
    assign ace_arsize   = sif.ar_chan.arsize;
    assign ace_arsnoop  = sif.ar_chan.arsnoop;
    assign ace_aruser   = sif.ar_chan.aruser;

    assign sif.ar_ready = ace_arready;
    assign ace_arvalid  = sif.ar_valid;
    // R Channel ---------------------------------------------------------------
    assign sif.r_chan.rdata   = ace_rdata;
    assign sif.r_chan.rid     = ace_rid;
    assign sif.r_chan.rlast   = ace_rlast;
    assign sif.r_chan.rresp   = ace_rresp;
    assign sif.r_chan.ruser   = ace_ruser;

    assign ace_rack     = sif.r_rack;
    assign ace_rready   = sif.r_ready;
    assign sif.r_valid  = ace_rvalid;
    // AW Channel --------------------------------------------------------------
    assign ace_awaddr   = sif.aw_chan.awaddr;
    assign ace_awbar    = sif.aw_chan.awbar;
    assign ace_awburst  = sif.aw_chan.awburst;
    assign ace_awcache  = sif.aw_chan.awcache;
    assign ace_awdomain = sif.aw_chan.awdomain;
    assign ace_awid     = sif.aw_chan.awid;
    assign ace_awlen    = sif.aw_chan.awlen;
    assign ace_awlock   = sif.aw_chan.awlock;
    assign ace_awprot   = sif.aw_chan.awprot;
    assign ace_awqos    = sif.aw_chan.awqos;
    assign ace_awregion = sif.aw_chan.awregion;
    assign ace_awsize   = sif.aw_chan.awsize;
    assign ace_awsnoop  = sif.aw_chan.awsnoop;
    assign ace_awuser   = sif.aw_chan.awuser;

    assign sif.aw_ready = ace_awready;
    assign ace_awvalid  = sif.aw_valid;
    // W Channel ---------------------------------------------------------------
    assign ace_wdata    = sif.w_chan.wdata;
    assign ace_wid      = sif.w_chan.wid;
    assign ace_wlast    = sif.w_chan.wlast;
    assign ace_wstrb    = sif.w_chan.wstrb;
    assign ace_wuser    = sif.w_chan.wuser;

    assign sif.w_ready  = ace_wready;
    assign ace_wvalid   = sif.w_valid;
    // B Channel ---------------------------------------------------------------
    assign sif.b_chan.bid   = ace_bid;
    assign sif.b_chan.bresp = ace_bresp;
    assign sif.b_chan.buser = ace_buser;

    assign ace_wack     = sif.b_wack;
    assign ace_bready   = sif.b_ready;
    assign sif.b_valid  = ace_bvalid;
    // AC Channel --------------------------------------------------------------
    assign sif.ac_chan.acaddr  = ace_acaddr;
    assign sif.ac_chan.acprot  = ace_acprot;
    assign sif.ac_chan.acsnoop = ace_acsnoop;

    assign ace_acready  = sif.ac_ready;
    assign sif.ac_valid = ace_acvalid;
    // CR Channel --------------------------------------------------------------
    assign ace_crresp = sif.cr_chan;

    assign sif.cr_ready  = ace_crready;
    assign ace_crvalid   = sif.cr_valid;
    // CD Channel --------------------------------------------------------------
    assign ace_cddata   = sif.cd_chan.cddata; 
    assign ace_cdlast   = sif.cd_chan.cdlast;

    assign sif.cd_ready = ace_cdready;
    assign ace_cdvalid  = sif.cd_valid;

endmodule
