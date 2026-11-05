`ifndef BFX_CI_PKG
`define BFX_CI_PKG

// BFX Coherent Interface Package, Using ACE Full Protocol

`include "bfx_pkg.sv"
`include "ace_pkg.sv"
`include "ace_typedef.svh"

package bfx_ci_pkg;

  // Interface IDs
  // This IDs are used to identify the interface that did a specific request. 
  // These distinguish is needed, because several modules can create requests, 
  // and the responses must be sent to the correct module that did the request.
  parameter int BFX_CONTROLLER_ID = 0;
  parameter int BFX_SNOOP_HANDLER_ID = 1;

  typedef logic [3:0] if_id_t;

  // Memory Interface Widths
  localparam int unsigned ADDR_WIDTH = bfx_pkg::ACE_ADDR_WIDTH; 
  localparam int unsigned ID_WIDTH   = 32'd16;
  localparam int unsigned DATA_WIDTH = bfx_pkg::ACE_DATA_WIDTH;
  localparam int unsigned STRB_WIDTH = DATA_WIDTH/8;
  localparam int unsigned USER_WIDTH = 32'd1;

  // Memory Interface
  typedef logic [ADDR_WIDTH-1:0]      acaddr_t;
  typedef logic [ID_WIDTH-1:0]        id_t;
  typedef logic [DATA_WIDTH-1:0]      cddata_t;
  typedef logic [STRB_WIDTH-1:0]      strb_t;
  typedef logic [USER_WIDTH-1:0]      user_t;
  
  `ACE_TYPEDEF_AR_CHAN_T(ci_ar_chan_t , acaddr_t, id_t  , user_t)
  `ACE_TYPEDEF_R_CHAN_T (ci_r_chan_t  , cddata_t, id_t  , user_t)
  `ACE_TYPEDEF_AW_CHAN_T(ci_aw_chan_t , acaddr_t, id_t  , user_t)
  `ACE_TYPEDEF_W_CHAN_T (ci_w_chan_t  , cddata_t, strb_t, id_t, user_t)
  `ACE_TYPEDEF_B_CHAN_T (ci_b_chan_t  , id_t    , user_t)
  `ACE_TYPEDEF_AC_CHAN_T(ci_ac_chan_t , acaddr_t)
  `ACE_TYPEDEF_CR_CHAN_T(ci_cr_chan_t)
  `ACE_TYPEDEF_CD_CHAN_T(ci_cd_chan_t , cddata_t)

  // Read Unit Interfaces
  typedef struct packed {     
    id_t               arid;
    acaddr_t           araddr;
    axi_pkg::len_t     arlen;
    axi_pkg::size_t    arsize;
    axi_pkg::cache_t   arcache;
    axi_pkg::prot_t    arprot;
    ace_pkg::bar_t     arbar;
    ace_pkg::domain_t  ardomain;
    ace_pkg::arsnoop_t arsnoop;
    if_id_t            if_id;
  } ci_read_req_t;

  typedef struct packed {     
    bfx_pkg::data_transfer_t  data;
    axi_pkg::resp_t           resp;   
  } ci_read_resp_t;

  // Write Unit Interfaces
  typedef struct packed {
    id_t                awid;     
    acaddr_t            awaddr;   
    axi_pkg::len_t      awlen;
    axi_pkg::size_t     awsize;
    axi_pkg::cache_t    awcache;
    axi_pkg::prot_t     awprot;
    ace_pkg::bar_t      awbar;
    ace_pkg::awsnoop_t  awsnoop;  
    ace_pkg::domain_t   awdomain;
    if_id_t             if_id;
  } ci_write_req_t;

  typedef struct packed {
    id_t                      wid;          
    bfx_pkg::data_transfer_t  wdata;  
    bfx_pkg::all_strb_t       wstrb;
    axi_pkg::len_t            wlen;
  } ci_write_data_t;

  typedef struct packed { 
    axi_pkg::resp_t error;   
    logic           fail;      
  } ci_write_resp_t;

  typedef struct packed { 
    acaddr_t            acaddr;    
    ace_pkg::acsnoop_t  acsnoop;
  } ci_ac_req_t;

  typedef struct packed { 
    ace_pkg::crresp_t  crresp;
  } ci_cr_resp_t;

  typedef struct packed { 
    bfx_pkg::cache_line_t  cache_line;      
  } ci_cd_resp_t;

endpackage

`endif
