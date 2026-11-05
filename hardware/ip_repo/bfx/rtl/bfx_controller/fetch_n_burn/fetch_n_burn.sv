
module fetch_n_burn #(
    parameter type mvc_req_t = logic, 
    parameter type mvc_pf_t = logic, 
    parameter type mvc_inj_t = logic, 
    parameter type mvc_brn_t = logic, 
    parameter type mi_read_req_t = logic,
    parameter type mi_read_resp_t = logic, 
    parameter type ci_read_req_t = logic,
    parameter type ci_read_resp_t = logic, 
    parameter type acaddr_t = logic,
    parameter type addr_t = logic,
    parameter type cache_line_t = logic,
    parameter type cache_set_t = logic
) (
    input logic           clk_i,
    input logic           rst_ni,
    // Input Channel - f-n-b Request
    output logic          req_ready_o,
    input  logic          req_valid_i,
    input  mvc_req_t      req_i,
    // Output - Memory Interface Read Request
    input  logic          mi_read_req_ready_i,
    output logic          mi_read_req_valid_o,
    output mi_read_req_t  mi_read_req_o,
    // Input - Memory Interface Read Response (Including Data)
    output logic          mi_read_resp_ready_o,
    input  logic          mi_read_resp_valid_i,
    input  mi_read_resp_t mi_read_resp_i,

    //****************************** Coherent Interface  *******************
    // Output - Snoop Request
    input  logic          ci_brn_req_ready_i,
    output logic          ci_brn_req_valid_o,
    output ci_read_req_t  ci_brn_req_o,
    // Input - Snoop Response 
    output logic          ci_brn_resp_ready_o,
    input  logic          ci_brn_resp_valid_i,
    input  ci_read_resp_t ci_brn_resp_i
);

  logic cache_hit;
  logic cache_empty;

  logic write_cl_ready;
  logic write_cl_valid;
  cache_set_t write_cl;

  logic pf_req_ready;
  logic pf_req_valid;
  mvc_pf_t pf_req;

  logic inj_req_ready;
  logic inj_req_valid;
  mvc_inj_t inj_req;

  logic  brn_req_ready;
  logic  brn_req_valid;
  mvc_brn_t brn_req;

  logic   read_cl_addr_ready;
  logic   read_cl_addr_valid;
  addr_t  read_cl_addr;

  logic  read_cl_ready;
  logic  read_cl_valid;
  cache_line_t read_cl;


  logic pf_end_prefetch;

  fetch_n_burn_cache #(
    .addr_t (addr_t),
    .data_t (cache_line_t),
    .cache_set_t (cache_set_t),
    .DEPTH  (bfx_mvc_pkg::MVC_CACHE_SIZE)
  ) i_fetch_n_burn_cache (
    .clk_i                (clk_i),
    .rst_ni               (rst_ni),
    // Input [<prefetch> 2 <cache>] -  Data in
    .write_cl_ready_o     (write_cl_ready),
    .write_cl_valid_i     (write_cl_valid),
    .write_cl_i           (write_cl),

    // Input [<inject> 2 <cache>] -  Read Addr
    .read_cl_addr_ready_o (read_cl_addr_ready), 
    .read_cl_addr_valid_i (read_cl_addr_valid), 
    .read_cl_addr_i       (read_cl_addr), 
    // Output [<cache> 2 <inject>] -  Data out
    .read_cl_ready_i      (read_cl_ready),
    .read_cl_valid_o      (read_cl_valid),
    .read_cl_o            (read_cl),   

    // Sideband Signals
    .hit_o                (cache_hit),
    .empty_o              (cache_empty)
  );

  fetch_n_burn_prefetch #(
    .mvc_pf_t(mvc_pf_t),
    .cache_set_t (cache_set_t),
    .mi_read_req_t(mi_read_req_t),
    .mi_read_resp_t(mi_read_resp_t)
  ) i_fetch_n_burn_prefetch (
    .clk_i              (clk_i),
    .rst_ni             (rst_ni),

    // Input Channel - prefetech Request
    .req_ready_o        (pf_req_ready),
    .req_valid_i        (pf_req_valid),
    .req_i              (pf_req),

    // <prefetch> 2 <cache>
    // Output - Read Request
    .rsp_ready_i        (write_cl_ready),
    .rsp_valid_o        (write_cl_valid),
    .rsp_o              (write_cl),

    // Output - Read Request
    .read_req_ready_i   (mi_read_req_ready_i),
    .read_req_valid_o   (mi_read_req_valid_o),
    .read_req_o         (mi_read_req_o),
    // Input - Read Response (Including Data)
    .read_resp_ready_o  (mi_read_resp_ready_o),
    .read_resp_valid_i  (mi_read_resp_valid_i),
    .read_resp_i        (mi_read_resp_i),
    // Sideband Signals
    .end_pf_o           (pf_end_prefetch)
  );

  fetch_n_burn_inject #(
    .addr_t (addr_t),
    .data_t (cache_line_t),
    .mvc_inj_t (mvc_inj_t)
  ) i_fetch_n_burn_inject (
    .clk_i          (clk_i),
    .rst_ni         (rst_ni),

    // Input [<controller> 2 <inject>] - Inject Request
    .req_ready_o    (inj_req_ready),
    .req_valid_i    (inj_req_valid),
    .req_i          (inj_req), 

    // Output [<inject> 2 <cache>] - CL ADDR 
    .cl_addr_ready_i (read_cl_addr_ready),
    .cl_addr_valid_o (read_cl_addr_valid),
    .cl_addr_o       (read_cl_addr),
    // Input [<cache> 2 <inject>] - CL
    .cl_ready_o      (read_cl_ready),
    .cl_valid_i      (read_cl_valid),
    .cl_i            (read_cl),

    // Output [<inject> 2 <top_module>] - Read Request
    .snoop_rsp_ready_i   (1),
    .snoop_rsp_valid_o   (),
    .snoop_rsp_o         (), // CL to inject

    // Sideband Signals
    .cache_hit_i        (cache_hit)
  );

  fetch_n_burn_burn #(
    .data_t         (cache_line_t),
    .acaddr_t       (acaddr_t),
    .mvc_brn_t      (mvc_brn_t),
    .mi_read_req_t  (mi_read_req_t),
    .mi_read_resp_t (mi_read_resp_t),
    .ci_read_req_t  (ci_read_req_t),
    .ci_read_resp_t (ci_read_resp_t)
  ) i_fetch_n_burn_burn (
    .clk_i          (clk_i),
    .rst_ni         (rst_ni),

    // Input [<controller> 2 <burn>] - burn Request
    .req_ready_o    (brn_req_ready),
    .req_valid_i    (brn_req_valid),
    .req_i          (brn_req),

    // Output [<burn> 2 <top_module>] - Snoop Request
    .brn_req_ready_i   (ci_brn_req_ready_i),
    .brn_req_valid_o   (ci_brn_req_valid_o),
    .brn_req_o         (ci_brn_req_o),
    // Input [<top_module> 2 <burn>] - Snoop Response 
    .brn_resp_ready_o  (ci_brn_resp_ready_o),
    .brn_resp_valid_i  (ci_brn_resp_valid_i),
    .brn_resp_i        (ci_brn_resp_i)
  );

  fetch_n_burn_controller #(
    .mvc_req_t(mvc_req_t),
    .mvc_pf_t(mvc_pf_t),
    .mvc_inj_t(mvc_inj_t),
    .mvc_brn_t(mvc_brn_t),
    .mi_read_req_t(mi_read_req_t),
    .mi_read_resp_t(mi_read_resp_t),
    .acaddr_t(acaddr_t),
    .addr_t(addr_t),
    .cache_line_t(cache_line_t)
  ) i_fetch_n_burn_controller (
    .clk_i              (clk_i),
    .rst_ni             (rst_ni),

    // Input [<top_module> 2 <controller>] - f-n-b Request
    .req_ready_o  (req_ready_o),
    .req_valid_i  (req_valid_i),
    .req_i        (req_i),

    // Output [<controller> 2 <prefetch>] - Prefetch Request
    .pf_req_ready_i (pf_req_ready),
    .pf_req_valid_o (pf_req_valid),
    .pf_req_o       (pf_req),

    // Output [<controller> 2 <inject>] - Inject Request
    .inj_req_ready_i  (inj_req_ready),
    .inj_req_valid_o  (inj_req_valid),
    .inj_req_o        (inj_req),

    // Output [<controller> 2 <burn>] - Burn Request
    .brn_req_ready_i  (brn_req_ready),
    .brn_req_valid_o  (brn_req_valid),
    .brn_req_o        (brn_req),
    
    // Sideband Signals
    .cache_empty_i      (cache_empty),
    .cache_hit_i        (cache_hit),
    .pf_end_prefetch_i  (pf_end_prefetch)
  );

endmodule
