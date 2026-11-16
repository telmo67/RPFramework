// Instruction Modules Unified, interfaces

interface rpf_instr_if #();

  //*************************** Instruction Execution Module Unit *******************************
  // Instruction Request
  logic                       req_ready;
  logic                       req_valid;
  isa_pkg::instr_t            req_instr;
  rpf_pkg::data_transfer_t    req_data;  
  // Instruction Response
  logic                       resp_ready;
  logic                       resp_valid;
  isa_pkg::resp_t             resp_info;

  modport master (
    // Instruction Request
    input   req_ready,
    output  req_valid,
    output  req_instr,
    output  req_data,
    // Instruction Response
    output  resp_ready,
    input   resp_valid,
    input   resp_info
  );

  modport slave (
    // Instruction Request
    output  req_ready,
    input   req_valid,
    input   req_instr,
    input   req_data,
    // Instruction Response
    input   resp_ready,
    output  resp_valid,
    output  resp_info
  );

endinterface
