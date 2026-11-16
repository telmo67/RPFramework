`ifndef RPF_SNP_PKG
`define RPF_SNP_PKG

// RPF Snoop Handler Package, Using ACE Full Protocol

`include "rpf_pkg.sv"

package rpf_snp_pkg;

  // localparam int unsigned ADDR_WIDTH = 32'd40;

  typedef struct packed {     
    rpf_ci_pkg::acaddr_t  acaddr;      
    ace_pkg::acsnoop_t    acsnoop; 
  } snp_req_t;

  typedef struct packed {     
    rpf_pkg::cache_line_t cache_line;      
    ace_pkg::crresp_t     crresp;      
  } snp_resp_t;

endpackage

`endif
