// Snoop Monitor Module, interfaces

interface bfx_snp_mon_if();

  //*************************** Snoop Monitor Module *******************************
  // Snoop Operation Request
  logic                             req_ready;
  logic                             req_valid;
  snp_monitor_pkg::snp_mon_req_t    req;
  // Snoop Operation Response
  logic                             resp_ready;
  logic                             resp_valid;
  snp_monitor_pkg::snp_mon_resp_t   resp;
  

  modport master (
    // Snoop Operation Request
    input   req_ready,
    output  req_valid,
    output  req,
    // Snoop Operation Response
    output  resp_ready,
    input   resp_valid,
    input   resp
  );


  modport slave(
    // Snoop Operation Request
    output  req_ready,
    input   req_valid,
    input   req,
    // Snoop Operation Response
    input   resp_ready,
    output  resp_valid,
    output  resp
  );
    
endinterface 