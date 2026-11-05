`ifndef BFX_MI_PKG
`define BFX_MI_PKG

// BFX Memory Interface Package, Using AXI Full Protocol

`include "bfx_pkg.sv"

package bfx_mi_pkg;

  // Memory Interface Widths
  localparam int unsigned ADDR_WIDTH = 32'd40;
  localparam int unsigned ID_WIDTH   = 32'd16;
  localparam int unsigned DATA_WIDTH = 32'd128;
  localparam int unsigned STRB_WIDTH = DATA_WIDTH/8;
  localparam int unsigned USER_WIDTH = 32'd1;

  // Memory Interface
  typedef logic [ADDR_WIDTH-1:0]  addr_t;
  typedef logic [ID_WIDTH-1:0]    id_t;
  typedef logic [DATA_WIDTH-1:0]  data_t;
  typedef logic [STRB_WIDTH-1:0]  strb_t;
  typedef logic [USER_WIDTH-1:0]  user_t;
  
  `AXI_TYPEDEF_AW_CHAN_T(mi_aw_chan_t , addr_t, id_t  , user_t)
  `AXI_TYPEDEF_W_CHAN_T (mi_w_chan_t  , data_t, strb_t, user_t)
  `AXI_TYPEDEF_B_CHAN_T (mi_b_chan_t  , id_t  , user_t)
  `AXI_TYPEDEF_AR_CHAN_T(mi_ar_chan_t , addr_t, id_t  , user_t)
  `AXI_TYPEDEF_R_CHAN_T (mi_r_chan_t  , data_t, id_t  , user_t)

  // Read Unit Interfaces
  typedef struct packed {     
    addr_t             addr;
    axi_pkg::len_t     len;
    axi_pkg::size_t    size;
    axi_pkg::prot_t    prot;
  } mi_read_req_t;

  typedef struct packed {     
    bfx_pkg::data_transfer_t data;      
  } mi_read_resp_t;

  // Write Unit Interfaces
  typedef struct packed {     
    addr_t             addr;
    axi_pkg::len_t     len;
    axi_pkg::size_t    size;
    axi_pkg::prot_t    prot;       
  } mi_write_req_t;

  typedef struct packed {     
    bfx_pkg::data_transfer_t  data;
    bfx_pkg::all_strb_t       strb;
    axi_pkg::len_t            len;      
  } mi_write_data_t;

  typedef struct packed { 
    axi_pkg::resp_t error;   
    logic           fail;      
  } mi_write_resp_t;

endpackage

`endif
