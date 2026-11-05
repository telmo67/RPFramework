// Snoop Unit Coherent Interface Module, interfaces

interface bfx_ci_su_if #();

  //*************************** CI ACE Snoop Unit ******************************
  // AC Request
  logic                        ac_req_ready;
  logic                        ac_req_valid;
  bfx_ci_pkg::ci_ac_req_t      ac_req;
  // CR Response
  logic                        cr_resp_ready;
  logic                        cr_resp_valid;
  bfx_ci_pkg::ci_cr_resp_t     cr_resp;
  // CD Resp
  logic                        cd_resp_ready;
  logic                        cd_resp_valid;
  bfx_ci_pkg::ci_cd_resp_t     cd_resp;    

  modport master (
    // AC Request
    output  ac_req_ready,
    input   ac_req_valid,
    input   ac_req,
    // CR Data
    input   cr_resp_ready,
    output  cr_resp_valid,
    output  cr_resp,
    // CD Response
    input   cd_resp_ready,
    output  cd_resp_valid,
    output  cd_resp 
  );

  modport slave (
    // AC Request
    input   ac_req_ready,
    output  ac_req_valid,
    output  ac_req,
    // CR Data
    output  cr_resp_ready,
    input   cr_resp_valid,
    input   cr_resp,
    // CD Response
    output  cd_resp_ready,
    input   cd_resp_valid,
    input   cd_resp 
  );  
  
endinterface
