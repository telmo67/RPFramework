// Read Unit Coherent Interface Module, interfaces

interface rpf_ci_ru_if #();

  //*************************** CI ACE Read Unit *******************************
  // Read Request
  logic                       read_req_ready;
  logic                       read_req_valid;
  rpf_ci_pkg::ci_read_req_t   read_req;
  // Read Response
  logic                       read_resp_ready;
  logic                       read_resp_valid;
  rpf_ci_pkg::ci_read_resp_t  read_resp;

  modport master (
    // Read Request
    input   read_req_ready,
    output  read_req_valid,
    output  read_req,
    // Read Response
    output  read_resp_ready,
    input   read_resp_valid,
    input   read_resp
  );

  modport slave (
    // Read Request
    output  read_req_ready,
    input   read_req_valid,
    input   read_req,
    // Read Response
    input   read_resp_ready,
    output  read_resp_valid,
    output  read_resp
  );

endinterface
