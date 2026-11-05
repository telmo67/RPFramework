// Description: This module decomposes a AXI SystemVerilog interface with the all
// the AXI signals in a bundle into its individual signals. This helps higly 
// complex modules with several interfaces to be easily connected to each other.  

module axi_decomposer #(
    parameter int ADDR_WIDTH = 32,
    parameter int DATA_WIDTH = 32,
    parameter int ID_WIDTH   = 16,
    parameter int USER_WIDTH = 1,
    parameter type addr_t   = logic [ADDR_WIDTH-1:0],
    parameter type data_t   = logic [DATA_WIDTH-1:0],
    parameter type id_t     = logic [ID_WIDTH-1:0], 
    parameter type user_t   = logic [USER_WIDTH-1:0], 
    parameter type strb_t   = logic [DATA_WIDTH/8-1:0],
    parameter type prot_t   = logic,
    parameter type resp_t   = logic,
    parameter type burst_t  = logic,
    parameter type cache_t  = logic,
    parameter type len_t    = logic,
    parameter type size_t   = logic,
    parameter type qos_t    = logic
) (
    // Input - Interface Composed
    bfx_axi_if.slave sif,

    // Output - Interface Decomposed
    // AW Channel
    output id_t     awid_o,
    output addr_t   awaddr_o,
    output len_t    awlen_o,
    output size_t   awsize_o,
    output burst_t  awburst_o,
    output logic    awlock_o,
    output cache_t  awcache_o,
    output prot_t   awprot_o,
    output qos_t    awqos_o,
    output user_t   awuser_o,
    output logic    awvalid_o,
    input  logic    awready_i,
    // W Channel
    output data_t   wdata_o,
    output strb_t   wstrb_o,
    output logic    wlast_o,
    output user_t   wuser_o,
    output logic    wvalid_o,
    input  logic    wready_i,
    // B Channel
    input  id_t     bid_i,
    input  resp_t   bresp_i,
    input  user_t   buser_i,
    input  logic    bvalid_i,
    output logic    bready_o,
    // AR Channel
    output id_t     arid_o,
    output addr_t   araddr_o,
    output len_t    arlen_o,
    output size_t   arsize_o,
    output burst_t  arburst_o,
    output logic    arlock_o,
    output cache_t  arcache_o,
    output prot_t   arprot_o,
    output qos_t    arqos_o,
    output user_t   aruser_o,
    output logic    arvalid_o,
    input  logic    arready_i,
    // R Channel
    input  id_t     rid_i,
    input  data_t   rdata_i,
    input  resp_t   rresp_i,
    input  logic    rlast_i,
    input  user_t   ruser_i,
    input  logic    rvalid_i,
    output logic    rready_o
);

    // AR Channel --------------------------------------------------------------
    assign arid_o               = sif.ar_chan.id;
    assign araddr_o             = sif.ar_chan.addr;
    assign arlen_o              = sif.ar_chan.len;
    assign arsize_o             = sif.ar_chan.size;
    assign arburst_o            = sif.ar_chan.burst;
    assign arlock_o             = sif.ar_chan.lock;
    assign arcache_o            = sif.ar_chan.cache;
    assign arprot_o             = sif.ar_chan.prot;
    assign arqos_o              = sif.ar_chan.qos;
    assign aruser_o             = sif.ar_chan.user;
    assign arvalid_o            = sif.ar_valid;
    assign sif.ar_ready         = arready_i;
    // R Channel ---------------------------------------------------------------
    assign sif.r_chan.id        = rid_i;
    assign sif.r_chan.data      = rdata_i;
    assign sif.r_chan.resp      = rresp_i;
    assign sif.r_chan.last      = rlast_i;
    assign sif.r_chan.user      = ruser_i;
    assign sif.r_valid          = rvalid_i;
    assign rready_o             = sif.r_ready;
    // AW Channel --------------------------------------------------------------
    assign awid_o               = sif.aw_chan.id;
    assign awaddr_o             = sif.aw_chan.addr;
    assign awlen_o              = sif.aw_chan.len;
    assign awsize_o             = sif.aw_chan.size;
    assign awburst_o            = sif.aw_chan.burst;
    assign awlock_o             = sif.aw_chan.lock;
    assign awcache_o            = sif.aw_chan.cache;
    assign awprot_o             = sif.aw_chan.prot;
    assign awqos_o              = sif.aw_chan.qos;
    assign awuser_o             = sif.aw_chan.user;
    assign awvalid_o            = sif.aw_valid;
    assign sif.aw_ready         = awready_i;
    // W Channel ---------------------------------------------------------------
    assign wdata_o              = sif.w_chan.data;
    assign wstrb_o              = sif.w_chan.strb;
    assign wlast_o              = sif.w_chan.last;
    assign wuser_o              = sif.w_chan.user;
    assign wvalid_o             = sif.w_valid;
    assign sif.w_ready          = wready_i;
    // B Channel ---------------------------------------------------------------
    assign sif.b_chan.id        = bid_i;
    assign sif.b_chan.resp      = bresp_i;
    assign sif.b_chan.user      = buser_i;
    assign sif.b_valid          = bvalid_i;
    assign bready_o             = sif.b_ready;

endmodule
