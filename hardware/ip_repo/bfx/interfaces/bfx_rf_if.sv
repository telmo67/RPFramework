interface bfx_rf_if #();

  logic ro_control_EN;
  logic [3:0] ro_control_Reserved1;
  logic [3:0] ro_control_FUNC;
  logic [4:0] ro_control_CRRESP;
  logic ro_control_ACFLT;
  logic ro_control_ADDRFLT;
  logic ro_control_Reserved2;
  logic ro_control_Reserved3;
  logic ro_control_ADLEN;
  logic ro_control_ADTEN;
  logic ro_control_ONESHOT;
  logic ro_control_MONEN;
  logic [3:0] ro_control_CMD;
  logic ro_control_STENDEN;
  logic ro_control_SNEAKEN;
  logic ro_control_REREADSEN;
  logic ro_status_Reserved;
  logic wo_status_Reserved_hw_set;
  logic ro_status_BUSY;
  logic wo_status_BUSY_hw_set;
  logic wo_status_BUSY_hw_clear;
  logic [15:0] wo_status_DEANON_COUNT;
  logic [31:0] ro_delay_data;
  logic [3:0] ro_acsnoop_type;
  logic [31:0] ro_base_addr_Data;
  logic [31:0] ro_mem_size_Data;
  logic [31:0] ro_arsnoop_Data;
  logic [31:0] ro_l_araddr_Data;
  logic [31:0] ro_h_araddr_Data;
  logic [31:0] ro_awsnoop_Data;
  logic [31:0] ro_l_awaddr_Data;
  logic [31:0] ro_h_awaddr_Data;
  logic [16*32-1:0] ro_wdata;
  logic [16*32-1:0] wo_rdata;
  logic [16*32-1:0] ro_start_pattern;
  logic [31:0] ro_start_pattern_size_data;
  logic [31:0] ro_word_index_data;
  logic [16*32-1:0] ro_end_pattern;
  logic [31:0] ro_end_pattern_size_data;
  logic [31:0] wo_deanon_addr_data;
  logic [31:0] ro_sneak_target_snoop_data;
  logic [31:0] ro_sneak_target_addr_data;
  logic [31:0] ro_sneak_target_size_data;
  logic [31:0] ro_sneak_addr_data;
  logic [31:0] ro_sneak_snoop_data;

  modport master (
    // Read only signals
    output  ro_control_EN,
    output  ro_control_Reserved1,
    output  ro_control_FUNC,
    output  ro_control_CRRESP,
    output  ro_control_ACFLT,
    output  ro_control_ADDRFLT,
    output  ro_control_Reserved2,
    output  ro_control_Reserved3,
    output  ro_control_ADLEN,
    output  ro_control_ADTEN,
    output  ro_control_ONESHOT,
    output  ro_control_MONEN,
    output  ro_control_CMD,
    output  ro_control_STENDEN,
    output  ro_control_SNEAKEN,
    output  ro_control_REREADSEN,
    output  ro_status_Reserved,
    output  ro_status_BUSY,
    output  ro_delay_data,
    output  ro_acsnoop_type,
    output  ro_base_addr_Data,
    output  ro_mem_size_Data,
    output  ro_arsnoop_Data,
    output  ro_l_araddr_Data,
    output  ro_h_araddr_Data,
    output  ro_awsnoop_Data,
    output  ro_l_awaddr_Data,
    output  ro_h_awaddr_Data,
    output  ro_wdata,
    output  ro_start_pattern,
    output  ro_start_pattern_size_data,
    output  ro_word_index_data,
    output  ro_end_pattern,
    output  ro_end_pattern_size_data,
    output  ro_sneak_target_snoop_data,
    output  ro_sneak_target_addr_data,
    output  ro_sneak_target_size_data,
    output  ro_sneak_addr_data,
    output  ro_sneak_snoop_data,
    // Write only signals
    input  wo_status_Reserved_hw_set,
    input  wo_status_BUSY_hw_set,
    input  wo_status_BUSY_hw_clear,
    input  wo_status_DEANON_COUNT,
    input  wo_rdata,  
    input  wo_deanon_addr_data
  );

   modport slave (    
    // Read only signals
    input  ro_control_EN,
    input  ro_control_Reserved1,
    input  ro_control_FUNC,
    input  ro_control_CRRESP,
    input  ro_control_ACFLT,
    input  ro_control_ADDRFLT,
    input  ro_control_Reserved2,
    input  ro_control_Reserved3,
    input  ro_control_ADLEN,
    input  ro_control_ADTEN,
    input  ro_control_ONESHOT,
    input  ro_control_MONEN,
    input  ro_control_CMD,
    input  ro_control_STENDEN,
    input  ro_control_SNEAKEN,
    input  ro_control_REREADSEN,
    input  ro_status_Reserved,
    input  ro_status_BUSY,
    input  ro_delay_data,
    input  ro_acsnoop_type,
    input  ro_base_addr_Data,
    input  ro_mem_size_Data,
    input  ro_arsnoop_Data,
    input  ro_l_araddr_Data,
    input  ro_h_araddr_Data,
    input  ro_awsnoop_Data,
    input  ro_l_awaddr_Data,
    input  ro_h_awaddr_Data,
    input  ro_wdata,
    input  ro_start_pattern,
    input  ro_start_pattern_size_data,
    input  ro_word_index_data,
    input  ro_end_pattern,
    input  ro_end_pattern_size_data,
    input  ro_sneak_target_snoop_data,
    input  ro_sneak_target_addr_data,
    input  ro_sneak_target_size_data,
    input  ro_sneak_addr_data,
    input  ro_sneak_snoop_data,
    // Write only signals
    output  wo_status_Reserved_hw_set,
    output  wo_status_BUSY_hw_set,
    output  wo_status_BUSY_hw_clear,
    output  wo_status_DEANON_COUNT,
    output  wo_rdata,  
    output  wo_deanon_addr_data
  );
  
endinterface
