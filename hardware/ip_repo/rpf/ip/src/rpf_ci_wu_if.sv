// Write Unit Coherent Interface Module, interfaces

interface rpf_ci_wu_if #();

  //*************************** CI ACE Write Unit ******************************
  // Write Request
  logic                        write_req_ready;
  logic                        write_req_valid;
  rpf_ci_pkg::ci_write_req_t   write_req;
  // Write Data
  logic                        write_data_ready;
  logic                        write_data_valid;
  rpf_ci_pkg::ci_write_data_t  write_data;
  // Write Response
  logic                        write_resp_ready;
  logic                        write_resp_valid;
  rpf_ci_pkg::ci_write_resp_t  write_resp;    

  modport master (
    // Write Request
    input   write_req_ready,
    output  write_req_valid,
    output  write_req,
    // Write Data
    input   write_data_ready,
    output  write_data_valid,
    output  write_data,
    // Write Response
    output  write_resp_ready,
    input   write_resp_valid,
    input   write_resp 
  );

  modport slave (
    // Write Request
    output  write_req_ready,
    input   write_req_valid,
    input   write_req,
    // Write Data
    output  write_data_ready,
    input   write_data_valid,
    input   write_data,
    // Write Response
    input   write_resp_ready,
    output  write_resp_valid,
    output  write_resp 
  );  
  
endinterface
