interface rpf_axi_if #();

  // AR Channel
  logic                     ar_ready;
  logic                     ar_valid;
  rpf_mi_pkg::mi_ar_chan_t  ar_chan;
  // R Channel
  logic                     r_ready;
  logic                     r_valid;
  rpf_mi_pkg::mi_r_chan_t   r_chan;
  // AW Channel
  logic                     aw_ready;
  logic                     aw_valid;
  rpf_mi_pkg::mi_aw_chan_t  aw_chan;
  // W Channel
  logic                     w_ready;
  logic                     w_valid;
  rpf_mi_pkg::mi_w_chan_t  w_chan;
  // B Channel
  logic                     b_ready;
  logic                     b_valid;
  rpf_mi_pkg::mi_b_chan_t   b_chan;

  modport master (
    // AR Channel
    input   ar_ready,
    output  ar_valid,
    output  ar_chan,
    // R Channel
    output  r_ready,
    input   r_valid,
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
    input   b_valid,
    input   b_chan
  );

  modport slave (    
    // AR Channel
    output  ar_ready,
    input   ar_valid,
    input   ar_chan,
    // R Channel
    input   r_ready,
    output  r_valid,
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
    output  b_valid,
    output  b_chan
  );
  
endinterface
