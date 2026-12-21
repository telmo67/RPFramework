`ifndef RPF_MVC_PKG
`define RPF_MVC_PKG

// RPF Monitor Vetted Code (MVC) Package

`include "rpf_pkg.sv"
`include "rpf_mi_pkg.sv"
`include "rpf_ci_pkg.sv"

package rpf_mvc_pkg;

  localparam int unsigned  REGISTER_WIDTH = 32'd32;
  // Number of cache lines the cache supports
  localparam int unsigned  MVC_CACHE_SIZE = 32'd8;
  // Prefecth window (MAX = MVC_CACHE_SIZE)
  localparam [$clog2(MVC_CACHE_SIZE)-1:0] MVC_PREFECTH_WINDOW = 2;

  typedef logic [REGISTER_WIDTH-1:0]  data_offset_t;
  typedef logic [REGISTER_WIDTH-1:0]  code_offset_t;

  typedef struct packed {     
    rpf_pkg::cache_line_t cache_line;
    rpf_mi_pkg::addr_t    addr;
  } cache_set_t;

  // Monitor Vetted Code (MVC) Request
  typedef struct packed {     
    rpf_mi_pkg::addr_t    data_base_addr;   
    data_offset_t         data_offset;
    rpf_mi_pkg::addr_t    vetted_code_base_addr;
    code_offset_t         vetted_code_offset;
    rpf_ci_pkg::acaddr_t  burn_acaddr;
  } mvc_req_t;

  // MVC Prefetch Request
  typedef struct packed {
    logic [$clog2(MVC_CACHE_SIZE)-1:0]  N_cls;
    rpf_mi_pkg::addr_t                  addr_base;
  } mvc_pf_t;

  // MVC Inject Request
  typedef struct packed {
    rpf_mi_pkg::addr_t  addr;
  } mvc_inj_t;

  // MVC Burn Request
  typedef struct packed {
    logic [$clog2(MVC_CACHE_SIZE)-1:0]  N_cls;
    rpf_ci_pkg::acaddr_t                acaddr;
  } mvc_brn_t;

endpackage

`endif
