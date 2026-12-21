// Snoop Handler Module, interfaces

interface rpf_snp_if #();

  //*************************** Snoop Handler Module *******************************
  // Snoop Request
  logic                       snp_req_ready;
  logic                       snp_req_valid;
  rpf_snp_pkg::snp_req_t      snp_req;
  // Snoop Response
  logic                       snp_resp_ready;
  logic                       snp_resp_valid;
  rpf_snp_pkg::snp_resp_t     snp_resp;
  

  modport master (
    // Snoop Request
    input   snp_req_ready,
    output  snp_req_valid,
    output  snp_req,
    // Snoop Response
    output  snp_resp_ready,
    input   snp_resp_valid,
    input   snp_resp
  );


  modport slave(
    // Snoop Request
    output  snp_req_ready,
    input   snp_req_valid,
    input   snp_req,
    // Snoop Response
    input   snp_resp_ready,
    output  snp_resp_valid,
    output  snp_resp
  );

endinterface
