`ifndef ACE_TYPEDEF
`define ACE_TYPEDEF

//------------------------------------------------------------------------------
// ACE Channels 
//------------------------------------------------------------------------------
`define ACE_TYPEDEF_AR_CHAN_T(ar_chan_t, addr_t, id_t, user_t)    \
  typedef struct packed {                                         \
    id_t                arid;                                       \
    addr_t              araddr;                                     \
    axi_pkg::len_t      arlen;                                      \
    axi_pkg::size_t     arsize;                                     \
    axi_pkg::burst_t    arburst;                                    \
    logic               arlock;                                     \
    axi_pkg::cache_t    arcache;                                    \
    axi_pkg::prot_t     arprot;                                     \
    axi_pkg::qos_t      arqos;                                      \
    axi_pkg::region_t   arregion;                                   \
    user_t              aruser;                                     \
    ace_pkg::bar_t      arbar;                                      \
    ace_pkg::domain_t   ardomain;                                   \
    ace_pkg::arsnoop_t  arsnoop;                                    \
  } ar_chan_t;

`define ACE_TYPEDEF_R_CHAN_T(r_chan_t, data_t, id_t, user_t)      \
  typedef struct packed {                                         \
    id_t            rid;                                           \
    data_t          rdata;                                         \
    axi_pkg::resp_t rresp;                                         \
    logic           rlast;                                         \
    user_t          ruser;                                         \
  } r_chan_t;
  
`define ACE_TYPEDEF_AW_CHAN_T(aw_chan_t, addr_t, id_t, user_t)    \
  typedef struct packed {                                         \
    id_t                awid;                                       \
    addr_t              awaddr;                                     \
    axi_pkg::len_t      awlen;                                      \
    axi_pkg::size_t     awsize;                                     \
    axi_pkg::burst_t    awburst;                                    \
    logic               awlock;                                     \
    axi_pkg::cache_t    awcache;                                    \
    axi_pkg::prot_t     awprot;                                     \
    axi_pkg::qos_t      awqos;                                      \
    axi_pkg::region_t   awregion;                                   \
    user_t              awuser;                                     \
    ace_pkg::bar_t      awbar;                                      \
    ace_pkg::domain_t   awdomain;                                   \
    ace_pkg::awsnoop_t  awsnoop;                                    \
  } aw_chan_t;

`define ACE_TYPEDEF_W_CHAN_T(w_chan_t, data_t, strb_t, id_t, user_t)      \
  typedef struct packed {                                           \
    id_t   wid;                                                    \
    data_t wdata;                                                  \
    strb_t wstrb;                                                  \
    logic  wlast;                                                  \
    user_t wuser;                                                  \
  } w_chan_t;

`define ACE_TYPEDEF_B_CHAN_T(b_chan_t, id_t, user_t)              \
  typedef struct packed {                                         \
    id_t            bid;                                           \
    axi_pkg::resp_t bresp;                                         \
    user_t          buser;                                         \
  } b_chan_t;

`define ACE_TYPEDEF_AC_CHAN_T(ac_chan_t, acaddr_t)                \
  typedef struct packed {                                         \
    acaddr_t            acaddr;                                   \
    ace_pkg::acsnoop_t  acsnoop;                                    \
    ace_pkg::acprot_t   acprot;                                     \
  } ac_chan_t;

`define ACE_TYPEDEF_CR_CHAN_T(cr_chan_t)                          \
  typedef struct packed {                                         \
    ace_pkg::crresp_t  crresp;                                    \
  } cr_chan_t;

`define ACE_TYPEDEF_CD_CHAN_T(cd_chan_t, cddata_t)                \
  typedef struct packed {                                         \
    cddata_t cddata;                                              \
    logic    cdlast;                                              \
  } cd_chan_t;

`endif
