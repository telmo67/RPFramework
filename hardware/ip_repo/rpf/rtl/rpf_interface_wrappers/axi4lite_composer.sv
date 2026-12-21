// Description: This module composes the AXI4-Lite interface from its decomposed 
// signals. It receives the slave interface signal by signal and outputs a master
// SystemVerilog interface with the all the AXI4-Lite signals in a bundle. This
// helps higly complex modules with several interfaces to be easily connected to
// each other.  

module axi4lite_composer #(
    parameter int ADDRESS_WIDTH = 32,
    parameter int DATA_WIDTH = 32,
    parameter type addr_t = logic [ADDRESS_WIDTH-1:0],
    parameter type data_t = logic [DATA_WIDTH-1:0],
    parameter type strb_t = logic [DATA_WIDTH/8-1:0],
    parameter type prot_t = logic,
    parameter type resp_t = logic
) (
    // Input - Interface Decomposed
    input  addr_t awaddr,
    input  prot_t awprot,
    input  logic  awvalid,
    output logic  awready,
    input  data_t wdata,
    input  strb_t wstrb,
    input  logic  wvalid,
    output logic  wready,
    output resp_t bresp,
    output logic  bvalid,
    input  logic  bready,
    input  addr_t araddr,
    input  prot_t arprot,
    input  logic  arvalid,
    output logic  arready,
    output data_t rdata,
    output resp_t rresp,
    output logic  rvalid,
    input  logic  rready,

    // Output - Interface Composed
    rggen_axi4lite_if.master mif
);

    // AW Channel
    assign mif.awaddr   = awaddr;
    assign mif.awprot   = awprot;
    assign mif.awvalid  = awvalid;
    assign awready      = mif.awready;

    // W Channel
    assign mif.wdata    = wdata;
    assign mif.wstrb    = wstrb;
    assign mif.wvalid   = wvalid;
    assign wready       = mif.wready;

    // B Channel
    assign bresp        = mif.bresp;
    assign bvalid       = mif.bvalid;
    assign mif.bready   = bready;

    // AR Channel
    assign mif.araddr   = araddr;
    assign mif.arprot   = arprot;
    assign mif.arvalid  = arvalid;
    assign arready      = mif.arready;

    // R Channel
    assign rdata        = mif.rdata;
    assign rresp        = mif.rresp;
    assign rvalid       = mif.rvalid;
    assign mif.rready   =  rready;

endmodule
