interface rpf_ace_if #();

  // AR Channel
  logic                     ar_ready;
  logic                     ar_valid;
  rpf_ci_pkg::ci_ar_chan_t  ar_chan;
  // R Channel
  logic                     r_ready;
  logic                     r_valid;
  logic                     r_rack;
  rpf_ci_pkg::ci_r_chan_t   r_chan;
  // AW Channel
  logic                     aw_ready;
  logic                     aw_valid;
  rpf_ci_pkg::ci_aw_chan_t  aw_chan;
  // W Channel
  logic                     w_ready;
  logic                     w_valid;
  rpf_ci_pkg::ci_w_chan_t   w_chan;
  // B Channel
  logic                     b_ready;
  logic                     b_wack;
  logic                     b_valid;
  rpf_ci_pkg::ci_b_chan_t   b_chan;
  // AC Channel
  logic                     ac_ready;
  logic                     ac_valid;
  rpf_ci_pkg::ci_ac_chan_t  ac_chan;
  // CD Channel
  logic                     cr_ready;
  logic                     cr_valid;
  rpf_ci_pkg::ci_cr_chan_t  cr_chan;
  // CR Channel
  logic                     cd_ready;
  logic                     cd_valid;
  rpf_ci_pkg::ci_cd_chan_t  cd_chan;

  modport master (
    // AR Channel
    input   ar_ready,
    output  ar_valid,
    output  ar_chan,
    // R Channel
    output  r_ready,
    input   r_valid,
    output  r_rack,
    input   r_chan,
    // AW Channel
    input   aw_ready,
    output  aw_valid,
    output  aw_chan,
    // W Channel
    input   w_ready,
    output  w_valid,
    output  w_chan,
    // B Channel
    output  b_ready,
    output  b_wack,
    input   b_valid,
    input   b_chan,
    // AC Channel
    output  ac_ready,
    input   ac_valid,
    input   ac_chan,
    // CD Channel
    input   cr_ready,
    output  cr_valid,
    output  cr_chan,
    // CR Channel
    input   cd_ready,
    output  cd_valid,
    output  cd_chan
  );

   modport slave (    
    // AR Channel
    output  ar_ready,
    input   ar_valid,
    input   ar_chan,
    // R Channel
    input   r_ready,
    output  r_valid,
    input   r_rack,
    output  r_chan,
    // AW Channel
    output  aw_ready,
    input   aw_valid,
    input   aw_chan,
    // W Channel
    output  w_ready,
    input   w_valid,
    input   w_chan,
    // B Channel
    input   b_ready,
    input   b_wack,
    output  b_valid,
    output  b_chan,
    // AC Channel
    input   ac_ready,
    output  ac_valid,
    output  ac_chan,
    // CD Channel
    output  cr_ready,
    input   cr_valid,
    input   cr_chan,
    // CR Channel
    output  cd_ready,
    input   cd_valid,
    input   cd_chan
  );
  
endinterface
