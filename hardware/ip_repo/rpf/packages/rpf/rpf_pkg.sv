`ifndef RPF_PKG
`define RPF_PKG

// AXI Package and typedefs
`include "axi_pkg.sv"
`include "typedef.svh"
// `include "axi/typedef.svh"

package rpf_pkg;

  // ACE Parameters
  localparam int unsigned ACE_ADDR_WIDTH    = 32'd44;
  localparam int unsigned ACE_DATA_WIDTH    = 32'd128;

  // Generic Parameters
  localparam int unsigned CACHE_LINE_SIZE_BITS  = 4*ACE_DATA_WIDTH;
  localparam int unsigned CACHE_LINE_SIZE_BYTES = CACHE_LINE_SIZE_BITS/8;

  typedef logic [CACHE_LINE_SIZE_BITS-1:0]  cache_line_t;

  localparam int unsigned MAX_TRANSFER_SIZE_BITS = 8*ACE_DATA_WIDTH;
  localparam int unsigned MAX_STRB_SIZE          = MAX_TRANSFER_SIZE_BITS/8;

  typedef logic [MAX_TRANSFER_SIZE_BITS-1:0] data_transfer_t;
  typedef logic [MAX_STRB_SIZE-1:0]          all_strb_t; 
  
endpackage

`endif
