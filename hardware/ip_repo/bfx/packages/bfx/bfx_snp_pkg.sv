`ifndef BFX_SNP_PKG
`define BFX_SNP_PKG

// BFX Snoop Handler Package, Using ACE Full Protocol

`include "bfx_pkg.sv"

package bfx_snp_pkg;

  // localparam int unsigned ADDR_WIDTH = 32'd40;

  typedef struct packed {     
    bfx_ci_pkg::acaddr_t  acaddr;      
    ace_pkg::acsnoop_t    acsnoop; 
  } snp_req_t;

  typedef struct packed {     
    bfx_pkg::cache_line_t cache_line;      
    ace_pkg::crresp_t     crresp;      
  } snp_resp_t;

endpackage

`endif
