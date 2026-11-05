`timescale 1ns / 1ps

`include "devil_in_fpga.vh"

module devil_controller#(
        parameter integer C_S_AXI_DATA_WIDTH    = 32, 
        parameter integer C_ACE_DATA_WIDTH      = 128,
        parameter integer C_ACE_ADDR_WIDTH      = 44,
        parameter integer C_ACE_ACSNOOP_WIDTH   = 4,
        parameter integer DEVIL_STATE_SIZE      = 5, // 32 states
        parameter integer CTRL_OUT_SIGNAL_WIDTH = 1,
        parameter type mi_read_req_t = logic,
        parameter type mi_read_resp_t = logic,
        parameter type mi_ar_chan_t = logic,
        parameter type mi_r_chan_t = logic,
        parameter type mi_write_req_t = logic,
        parameter type mi_write_data_t = logic,
        parameter type mi_write_resp_t = logic,
        parameter type mi_aw_chan_t = logic,
        parameter type mi_w_chan_t = logic,
        parameter type mi_b_chan_t = logic,
        parameter type ci_read_req_t = logic,
        parameter type ci_read_resp_t = logic, 
        parameter type acaddr_t = logic,
        parameter type addr_t = logic,
        parameter type cache_line_t = logic
        )
        (
        input  wire                             ace_aclk,
        input  wire                             ace_aresetn,
        input  wire                             i_en,
        input  wire                       [3:0] i_cmd,
        input  wire                             i_trigger,
        input  wire      [C_ACE_ADDR_WIDTH-1:0] i_acaddr_snapshot,
        input  wire   [C_ACE_ACSNOOP_WIDTH-1:0] i_acsnoop_snapshot,
        output wire      [DEVIL_STATE_SIZE-1:0] o_fsm_devil_controller,
        output wire                             o_end_devil_controller,

        // Internal Signals, from devil to devil controller 
        input  wire                             i_end_active_devil,
        input  wire                             i_active_devil_busy,
        input  wire                             i_end_passive_devil,
        input  wire                             i_end_reply,
        input  wire  [(C_ACE_DATA_WIDTH*4)-1:0] i_cache_line_active_devil,
        output wire  [(C_ACE_DATA_WIDTH*4)-1:0] o_cache_line_active_devil,
        output wire  [(C_ACE_DATA_WIDTH*4)-1:0] o_cache_line_passive_devil,
        output wire                             o_internal_adl_en,
        output wire                             o_internal_adt_en,
        output wire                             o_trigger_active, 
        input wire                              i_active_r_phase,

        // External Signals, from register file / PS
        input  wire   [(C_ACE_DATA_WIDTH*4)-1:0] i_external_cache_line, 
        input  wire   [(C_ACE_DATA_WIDTH*4)-1:0] i_external_cache_line_start_pattern, 
        input  wire   [(C_ACE_DATA_WIDTH*4)-1:0] i_external_cache_line_end_pattern, 
        input  wire                        [3:0] i_external_arsnoop_Data,
        input  wire                        [2:0] i_external_awsnoop_Data,
        input  wire                       [31:0] i_external_l_araddr_Data,
        input  wire                       [31:0] i_external_l_awaddr_Data,
        input  wire                        [4:0] i_start_pattern_size,
        input  wire                        [4:0] i_end_pattern_size,
        input  wire                       [31:0] i_word_index,
        input  wire     [C_S_AXI_DATA_WIDTH-1:0] i_delay_reg,
        input  wire                              i_stenden, 
        input  wire     [C_S_AXI_DATA_WIDTH-1:0] i_control_reg,
        input wire                        [31:0] i_base_addr_reg, 
        input wire                        [31:0] i_addr_size_reg, 
        output wire                       [15:0] o_deanon_counter,
        output wire       [C_ACE_ADDR_WIDTH-1:0] o_output_addr,
        input wire                        [31:0] i_sneak_target_snoop,
        input wire                        [31:0] i_sneak_target_addr, 
        input wire                        [31:0] i_sneak_target_size,
        input wire                        [31:0] i_sneak_addr,
        input wire                         [3:0] i_sneak_snoop,
        input wire                               i_sneak_en,
        input wire                               i_redirect_reads_en, 
        output wire                              o_status_BFX_READY,
        output wire                              o_status_BFX_BURNED,
        input wire [31:0]                        i_signature_0,
        input wire [31:0]                        i_signature_1,
        input wire [31:0]                        i_signature_2,
        input wire [31:0]                        i_signature_3,
        input wire                               i_control_BFX_EN,
        input wire [31:0]                        i_bfx_read_offset,
        input wire [ 8:0]                        i_h_araddr,
        input wire [31:0]                        i_l_araddr,

        // axi_full_decim signals
        input wire                               i_decim_end,
        output wire                              o_decim_trigger,
        output wire                        [3:0] o_decim_func,
        output wire                              o_decim_read_en,
        output wire                              o_decim_write_en,
        input  wire   [(C_ACE_DATA_WIDTH*4)-1:0] i_decim_read_cache_line,
        output wire   [(C_ACE_DATA_WIDTH*4)-1:0] o_decim_write_cache_line,
        output wire  [CTRL_OUT_SIGNAL_WIDTH-1:0] o_decim_controller_signals,

        // Internal Signals, from devil controller to BRAM
        output wire                        		  o_trigger_bram_write,
	    output wire                        [14:0] o_bram_addr,
	    output wire    [(C_ACE_DATA_WIDTH*4)-1:0] o_bram_data,
        input  wire                               i_bram_end,

        // Internal Signals, from devil controller to devil passive
        output wire                               o_reply_type,
        output wire   [CTRL_OUT_SIGNAL_WIDTH-1:0] o_controller_signals,

        //****************************** Memory Interface  *********************
        // Output - Read Request
        input  logic            read_req_ready_i,
        output logic            read_req_valid_o,
        output mi_read_req_t    read_req_o,
        // Input - Read Response (Including Data)
        output  logic           read_resp_ready_o,
        input   logic           read_resp_valid_i,
        input   mi_read_resp_t  read_resp_i,

        // Output - Write Request
        input  logic            write_req_ready_i,
        output logic            write_req_valid_o,
        output mi_write_req_t   write_req_o,
        // Output - Write Data
        input  logic            write_data_ready_i,
        output logic            write_data_valid_o,
        output mi_write_data_t  write_data_o,
        // Input - Write Response
        output  logic           write_resp_ready_o,
        input   logic           write_resp_valid_i,
        input   mi_write_resp_t write_resp_i,
        
        //****************************** Coherent Interface  *******************
        // Output - Snoop Request
        input  logic            brn_req_ready_i,
        output logic            brn_req_valid_o,
        output ci_read_req_t    brn_req_o,
        // Input - Snoop Response 
        output logic            brn_resp_ready_o,
        input  logic            brn_resp_valid_i,
        input  ci_read_resp_t   brn_resp_i
    );

//------------------------------------------------------------------------------
// FSM STATES AND DEFINES
//------------------------------------------------------------------------------
        parameter [DEVIL_STATE_SIZE-1:0]    DEVIL_IDLE                      = 0,
                                            DEVIL_SEARCH_PATTERN            = 1,
                                            DEVIL_CHOOSE_CMD                = 2, 
                                            DEVIL_LEAK_KEY                  = 3,
                                            DEVIL_LEAK_KEY_READ             = 4,
                                            DEVIL_LEAK_KEY_ST_BRAM          = 5,
                                            DEVIL_POISON_ACTION             = 6,
                                            DEVIL_REPLY                     = 7,
                                            DEVIL_END_OP                    = 8,
                                            DEVIL_PARTIAL_MATCH             = 9,
                                            DEVIL_READ_NEXT_CL              = 10,
                                            DEVIL_TAMPER_CL                 = 11,
                                            DEVIL_DELAY_CR                  = 12,
                                            DEVIL_DEANON_ADDR               = 13,
                                            DEVIL_DETECT_SNOOP              = 14,
                                            DEVIL_SNEAK_SNOOP               = 15,
                                            DEVIL_SNEAK_REPLY               = 16, 
                                            DEVIL_DUMMY_REPLY               = 17, 
                                            DEVIL_ISSUE_SNOOP               = 18,
                                            DEVIL_MONITOR_TRANS             = 19,
                                            DEVIL_REDIRECT                  = 20,
                                            DEVIL_REDIRECT_READ             = 21,
                                            BFX_SIGNATURE                   = 22,
                                            BFX_MONITOR_VETTED_CODE         = 23,
                                            BFX_MONITOR_VETTED_CODE_READ    = 24,
                                            BFX_BURN                        = 25, 
                                            BFX_BURN_COMPLETION             = 26,
                                            BFX_INJECT_DATA_POOL_0          = 27,
                                            BFX_INJECT_DATA_POOL_1          = 28;

    `define CMD_LEAK                    0
    `define CMD_POISON                  1
    `define CMD_TAMPER_CL               2
    `define CMD_DELAY_CR                3
    `define CMD_DEANON                  4
    `define CMD_HOLD                    5
    `define CMD_REDIRECT                6
    `define CMD_BFX_SIGNATURE           7
    `define CMD_BFX_MONITOR_VETTED_CODE 8
    `define CMD_BFX_BURN                9

    `define CL_LINE_BYTES   64
    `define CL_LINE_BITS    `CL_LINE_BYTES*8 // 512 bits
    `define PEM_SIZE        32'h6C0*8  // Number of bits to fetch -> Enough for a RSA key with 2048 bits

    `define READ    `READ_SNOOP
    `define Write   `WRITE_SNOOP

//------------------------------------------------------------------------------
// WIRES
//------------------------------------------------------------------------------
    wire    w_full_match;
    wire    w_partial_match;
    wire    [3:0] w_match_offset;
    wire    w_op_end;    
    wire    w_addr_filter;
    wire    w_outstanding_snoops;
//------------------------------------------------------------------------------
// REGISTERS
//------------------------------------------------------------------------------ 
    reg       [DEVIL_STATE_SIZE-1:0] fsm_devil_controller;       
    reg       [C_ACE_ADDR_WIDTH-1:0] r_controller_araddr;
    reg       [C_ACE_ADDR_WIDTH-1:0] r_bfx_vetted_code_addr;
    reg                        [3:0] r_controller_arsnoop;
    reg       [C_ACE_ADDR_WIDTH-1:0] r_controller_awaddr;
    reg                        [2:0] r_controller_awsnoop;
    reg                        [1:0] r_controller_ardomain;
    reg                              r_trigger_reply;    
    reg                        [3:0] r_active_func;
    reg                              r_passive_func;
    reg   [(C_ACE_DATA_WIDTH*4)-1:0] r_save_cache_line; 
    reg   [(C_ACE_DATA_WIDTH*4)-1:0] r_write_cache_line_passive; 
    reg   [(C_ACE_DATA_WIDTH*4)-1:0] r_write_cache_line_active; 
    reg                              r_read_snoop_en;
    reg                              r_write_snoop_en;
    reg                              r_trigger_active;
    reg                              r_decim_trigger;
    reg                              r_decim_read_en; 
    reg                              r_decim_write_en; 
    reg                       [15:0] r_deanon_counter;
    reg       [C_ACE_ADDR_WIDTH-1:0] r_output_addr;
    reg   [(C_ACE_DATA_WIDTH*4)-1:0] r_pattern;
    reg                        [4:0] r_pattern_size;
    reg                        [4:0] r_pattern_size_save;
    reg                        [3:0] r_match_offset;
    reg                              r_match_pattern_trigger; 
    reg                              r_target_snoop_detected; 
    reg                       [15:0] r_pem_size;
    reg                              r_trigger_bram_write;
    reg                       [14:0] r_bram_addr;
    reg   [(C_ACE_DATA_WIDTH*4)-1:0] r_bram_data;
    reg                       [31:0] r_counter; 
    reg                              r_start_pattern_macth;
    reg                              r_status_BFX_READY;
    reg                              r_status_BFX_BURNED;
    reg       [C_ACE_ADDR_WIDTH-1:0] r_decim_araddr;
    reg       [C_ACE_ADDR_WIDTH-1:0] r_decim_awaddr;
    reg                        [3:0] r_trans_type;    
    reg                              r_outstanding_burns;

    logic                   req_ready;
    logic                   req_valid;
    bfx_mvc_pkg::mvc_req_t  mvc_req;

//------------------------------------------------------------------------------
// INPUTS/OUTPUTS
//------------------------------------------------------------------------------
    assign o_fsm_devil_controller   = fsm_devil_controller;
    assign o_end_devil_controller  = (fsm_devil_controller == DEVIL_END_OP) ? 1 : 0;

    `include "devil_ctrl_defines.vh"
    
    assign o_controller_signals[CTRL_SIGNAL1_WIDTH-1:0]                   = r_controller_araddr;
    assign o_controller_signals[CTRL_SIGNAL2_WIDTH-1:CTRL_SIGNAL1_WIDTH]  = r_controller_arsnoop;
    assign o_controller_signals[CTRL_SIGNAL3_WIDTH-1:CTRL_SIGNAL2_WIDTH]  = r_controller_awaddr;
    assign o_controller_signals[CTRL_SIGNAL4_WIDTH-1:CTRL_SIGNAL3_WIDTH]  = r_controller_awsnoop;
    assign o_controller_signals[CTRL_SIGNAL5_WIDTH-1:CTRL_SIGNAL4_WIDTH]  = r_controller_ardomain;
    assign o_controller_signals[CTRL_SIGNAL6_WIDTH-1:CTRL_SIGNAL5_WIDTH]  = r_active_func;
    assign o_controller_signals[CTRL_SIGNAL7_WIDTH-1:CTRL_SIGNAL6_WIDTH]  = r_trigger_reply;
    assign o_reply_type = r_passive_func;

    assign o_decim_controller_signals[CTRL_SIGNAL1_WIDTH-1:0]                   = r_decim_araddr;
    assign o_decim_controller_signals[CTRL_SIGNAL2_WIDTH-1:CTRL_SIGNAL1_WIDTH]  = 0;
    assign o_decim_controller_signals[CTRL_SIGNAL3_WIDTH-1:CTRL_SIGNAL2_WIDTH]  = r_decim_awaddr;
    assign o_decim_controller_signals[CTRL_SIGNAL4_WIDTH-1:CTRL_SIGNAL3_WIDTH]  = 0;
    assign o_decim_controller_signals[CTRL_SIGNAL5_WIDTH-1:CTRL_SIGNAL4_WIDTH]  = 0;
    assign o_decim_controller_signals[CTRL_SIGNAL6_WIDTH-1:CTRL_SIGNAL5_WIDTH]  = r_trans_type;
    assign o_decim_controller_signals[CTRL_SIGNAL7_WIDTH-1:CTRL_SIGNAL6_WIDTH]  = 0;    

    assign o_cache_line_active_devil  = r_write_cache_line_active;
    assign o_cache_line_passive_devil = r_write_cache_line_passive;

    assign o_internal_adl_en = r_read_snoop_en;
    assign o_internal_adt_en = r_write_snoop_en;
    assign o_trigger_active  = r_trigger_active;

    assign o_trigger_bram_write     = r_trigger_bram_write;
    assign o_bram_addr              = r_bram_addr;
    assign o_bram_data              = r_bram_data;

    assign o_deanon_counter = r_deanon_counter;
    assign o_output_addr    = r_output_addr;

    assign o_status_BFX_READY   = r_status_BFX_READY;
    assign o_status_BFX_BURNED  = r_status_BFX_BURNED;

    assign o_decim_trigger          = r_decim_trigger; 
    assign o_decim_func             = r_trans_type;
    assign o_decim_read_en          = r_decim_read_en;
    assign o_decim_write_en         = r_decim_write_en; 
    assign o_decim_write_cache_line = 0;

//------------------------------------------------------------------------------
// DEVIL-IN-THE-FPGA CONTROL REGISTERS
//------------------------------------------------------------------------------
    // Devil-in-the-fpga Control Reg parameters/bits
    wire [3:0] w_func;
    wire       w_mon_en; // Enable Transactions Monitor

    assign w_func = i_control_reg[8:5];
    assign w_mon_en = i_control_reg[21]; // Passive Data Tampering Enable 

//------------------------------------------------------------------------------
// Inernal Signals
//------------------------------------------------------------------------------
    assign w_addr_filter  = (i_acaddr_snapshot[31:0] >= i_base_addr_reg[31:0]) 
                         && (i_acaddr_snapshot[31:0] < (i_base_addr_reg[31:0] + i_addr_size_reg[31:0])) ? 1 : 0;

    assign  w_outstanding_snoops = r_outstanding_burns;// | r_outstanding_sneaks;

    // assign read_req_valid_o     = r_decim_trigger;
    // assign read_req_o.addr      = {i_h_araddr, i_l_araddr}+(i_bfx_read_offset&~6'b11_1111); 
    
    // assign read_resp_ready_o    = (fsm_devil_controller == BFX_INJECT_DATA_POOL_0) ? 1 : 0;

    assign req_valid = ((fsm_devil_controller == BFX_INJECT_DATA_POOL_0) || 
                        (fsm_devil_controller == BFX_INJECT_DATA_POOL_0))? 1: 0;
//------------------------------------------------------------------------------
// FSM
//------------------------------------------------------------------------------
    always @(posedge ace_aclk)
    begin
    if(~ace_aresetn || !i_en)
        begin
        fsm_devil_controller <= DEVIL_IDLE;
        r_trigger_reply <= 0;
        r_counter <= 0;
        r_pattern <= 0;
        r_pem_size <= 0;
        r_bram_addr <= 0;
        r_bram_data <= 0;
        r_trans_type <= 0;
        r_active_func <= 0;
        r_output_addr <= 0;
        r_decim_araddr <= 0;
        r_decim_awaddr <= 0;
        r_passive_func <= 0;
        r_match_offset <= 0;
        r_pattern_size <= 0;
        r_decim_trigger <= 0;
        r_decim_read_en <= 0;
        r_decim_write_en <= 0;
        r_trigger_active <= 0;
        r_deanon_counter <= 0;
        r_read_snoop_en <= 0;
        r_write_snoop_en <= 0;
        r_save_cache_line <= 0;
        r_status_BFX_READY <=  0;
        r_outstanding_burns <= 0;
        r_status_BFX_BURNED <= 0;
        r_pattern_size_save <= 0;
        r_controller_araddr <= 0;
        r_controller_awaddr <= 0;
        r_trigger_bram_write <= 0;
        r_controller_arsnoop <= 0;
        r_controller_awsnoop <= 0;
        r_start_pattern_macth <= 0;
        r_controller_ardomain <= 0;
        r_bfx_vetted_code_addr <= 0;
        r_match_pattern_trigger <= 0;
        r_target_snoop_detected <= 0;
        r_write_cache_line_active <= 0;
        r_write_cache_line_passive <= 0;

        mvc_req <= '0;
        end 
    else
        begin
            case (fsm_devil_controller)                                                                                                                                 
            DEVIL_IDLE: // 0
                begin
                    r_passive_func <= `DUMMY_REPLY;

                    if(i_cmd[3:0] != `CMD_BFX_BURN) begin
                        r_status_BFX_BURNED <= 0;
                    end

                    if(i_control_BFX_EN && r_status_BFX_READY) begin
                        r_status_BFX_READY <= 0;
                    end 

                    if(i_trigger)
                    // The IP for now, can only handle one operation at a time
                    // so we need to make sure that until the outstanding operation
                    // is not finished we don't do nothing, but still keep responsing 
                    // to the snoop requests to not stall the system
                        if(w_mon_en && !w_outstanding_snoops)
                            fsm_devil_controller <= DEVIL_MONITOR_TRANS;     
                        else
                            fsm_devil_controller <= DEVIL_CHOOSE_CMD;
                    else 
                        fsm_devil_controller <= DEVIL_IDLE;              
                end
            DEVIL_MONITOR_TRANS: 
                begin
                    // ReadNoSnoop , ardomain = 2'b00 and arsnoop = 4'b0000
                    r_controller_araddr <= i_acaddr_snapshot;
                    r_controller_arsnoop <= 4'b0000; 
                    r_controller_ardomain <= 2'b00; 

                    // trigger read snoop
                    r_active_func <= `READ_SNOOP; // Read snoop
                    
                    // Enable Read Snoop
                    r_trigger_active <= 1;
                    r_read_snoop_en <= 1; // Enable Read Snoop (internal trigger)
                    // r_write_snoop_en <= 0; // En Write Snoop (internal trigger)

                     if(i_end_active_devil & r_trigger_active) begin
                        r_read_snoop_en <= 0; 
                        r_trigger_active  <= 0;
                        fsm_devil_controller <= DEVIL_SEARCH_PATTERN; 
                    end
                    else
                        fsm_devil_controller <= fsm_devil_controller; 
                end
            DEVIL_SEARCH_PATTERN: // 1
                begin 
                    r_save_cache_line <= i_cache_line_active_devil;

                    // Choose the Pattern to be searched for
                    r_pattern <= ((r_start_pattern_macth == 0) ? i_external_cache_line_start_pattern : i_external_cache_line_end_pattern);
                    r_pattern_size <= ((r_start_pattern_macth == 0) ? i_start_pattern_size : i_end_pattern_size);
                    
                    r_match_pattern_trigger <= 1;

                    if(w_op_end) begin
                        r_match_pattern_trigger <= 0;
                        // Match (when we just want to have 1 trigger pattern)
                        if(w_full_match) 
                            begin
                                // End Pattern Match (
                                if(i_stenden && r_start_pattern_macth)
                                    begin
                                            if(i_cmd[3:0] == `CMD_HOLD)
                                            // Sneak Snoop Reply
                                            fsm_devil_controller <= DEVIL_DETECT_SNOOP;
                                        else
                                            fsm_devil_controller <= DEVIL_REPLY;
                                        r_start_pattern_macth <= 0;
                                    end
                                else
                                // Start Pattern Match
                                    begin
                                        fsm_devil_controller <= DEVIL_CHOOSE_CMD;
                                        if(i_stenden)
                                            r_start_pattern_macth <= 1;
                                    end
                            end
                        else if(w_partial_match)  
                            begin
                                fsm_devil_controller <= DEVIL_READ_NEXT_CL;
                                r_match_offset <=  w_match_offset;
                                r_pattern_size_save <= r_pattern_size;
                            end
                        // Middle Condition (Snoops between Start & Stop)
                        else if(!w_full_match && !w_partial_match && i_stenden && r_start_pattern_macth) 
                            begin 
                                fsm_devil_controller <= DEVIL_CHOOSE_CMD; // Action
                            end
                        // !match && !i_stenden
                        else
                            begin 
                                if(i_cmd[3:0] == `CMD_HOLD)
                                    // Sneak Snoop Reply
                                    fsm_devil_controller <= DEVIL_DETECT_SNOOP;
                                else
                                    fsm_devil_controller <= DEVIL_REPLY;
                            end
                    end                                          
                end
            DEVIL_READ_NEXT_CL: // 9
                begin 
                    // Read Snoop
                    r_controller_araddr   <= (i_acaddr_snapshot+32'h40); // next CL
                    // ReadNoSnoop , ardomain = 2'b00 and arsnoop = 4'b0000
                    r_controller_arsnoop  <= 4'b0000; // ReadNoSnoop
                    r_controller_ardomain <= 2'b00; // outer shareable

                    // Trigger Read Snoop
                    r_active_func <= `READ_SNOOP; // Read snoop

                    // Enable Read Snoop
                    r_read_snoop_en <= 1; 
                    r_trigger_active <= 1;

                    if(i_end_active_devil & r_trigger_active) begin
                        fsm_devil_controller <= DEVIL_PARTIAL_MATCH; 
                        r_read_snoop_en <= 0; 
                        r_trigger_active  <= 0;
                    end
                    else
                        fsm_devil_controller <= fsm_devil_controller;                                               
                end
            DEVIL_PARTIAL_MATCH: // 10
                begin 
                    // Compare the remaining pattern 
                    r_pattern <= r_pattern >> ((r_pattern_size_save-r_match_offset)*32);
                    r_pattern_size <= r_match_offset;
                    r_match_pattern_trigger <= 1;
                    if(w_op_end) begin
                        r_match_pattern_trigger <= 0;
                        if(w_full_match) 
                            fsm_devil_controller <= DEVIL_CHOOSE_CMD;
                        else
                            fsm_devil_controller <= DEVIL_REPLY;
                    end
                    else
                        fsm_devil_controller <= fsm_devil_controller;                                               
                end
            DEVIL_CHOOSE_CMD:  // 2
                begin
                    case (i_cmd[3:0])
                        `CMD_LEAK  : 
                        begin
                            if(w_outstanding_snoops)
                                fsm_devil_controller <= DEVIL_DUMMY_REPLY;  
                            else
                                fsm_devil_controller <= DEVIL_LEAK_KEY;
                        end
                        `CMD_POISON  : 
                        begin
                            if(w_outstanding_snoops)
                                fsm_devil_controller <= DEVIL_DUMMY_REPLY;  
                            else
                                fsm_devil_controller <= DEVIL_POISON_ACTION;
                        end
                        `CMD_TAMPER_CL  : 
                        begin
                            if(w_outstanding_snoops)
                                fsm_devil_controller <= DEVIL_DUMMY_REPLY;  
                            else
                                fsm_devil_controller <= DEVIL_TAMPER_CL;
                        end
                        `CMD_DELAY_CR  : 
                        begin
                            if(w_outstanding_snoops)
                                fsm_devil_controller <= DEVIL_DUMMY_REPLY;  
                            else
                                fsm_devil_controller <= DEVIL_DELAY_CR; 
                        end
                        `CMD_DEANON  : 
                        begin
                            if(w_outstanding_snoops)
                                fsm_devil_controller <= DEVIL_DUMMY_REPLY;  
                            else
                                fsm_devil_controller <= DEVIL_DEANON_ADDR; 
                        end
                        `CMD_HOLD  : 
                        begin
                            if(w_outstanding_snoops)
                                fsm_devil_controller <= DEVIL_DUMMY_REPLY;  
                            else
                                fsm_devil_controller <= DEVIL_DETECT_SNOOP; 
                        end
                        `CMD_REDIRECT:
                        begin
                            if(w_outstanding_snoops)
                                fsm_devil_controller <= DEVIL_DUMMY_REPLY;  
                            else
                                fsm_devil_controller <= DEVIL_REDIRECT; 
                        end
                        `CMD_BFX_SIGNATURE:
                        begin
                            if(w_outstanding_snoops)
                                fsm_devil_controller <= DEVIL_DUMMY_REPLY;  
                            else
                                fsm_devil_controller <= BFX_SIGNATURE; 
                        end
                        `CMD_BFX_MONITOR_VETTED_CODE:
                        begin
                            if(w_outstanding_snoops)
                                fsm_devil_controller <= DEVIL_DUMMY_REPLY;  
                            else begin
                                // This will now just trigger the Monitor Vetted 
                                // Code Insruction/Module and wait for the completoion
                                // of the action (in a non-blocking way) 
                                // fsm_devil_controller <= BFX_MONITOR_VETTED_CODE;
                                // // Check if snoop request matches the vetted code DATA_POOL addr
                                if(i_acaddr_snapshot[31:0] == (r_bfx_vetted_code_addr[31:0]+i_base_addr_reg[31:0])) // fake hit DATA_POOL_0
                                    fsm_devil_controller <= BFX_INJECT_DATA_POOL_0; 
                                else if(i_acaddr_snapshot[31:0] == (r_bfx_vetted_code_addr[31:0]+i_base_addr_reg[31:0]+12'h100)) // fake hit DATA_POOL_1 (DATA_POOL_0+4*CACHELINE_SIZE)
                                    fsm_devil_controller <= BFX_INJECT_DATA_POOL_1; 
                                else // Miss
                                    fsm_devil_controller <= DEVIL_DUMMY_REPLY;  
                            end
                        end
                        `CMD_BFX_BURN:
                        begin
                            if(w_outstanding_snoops)
                                if(r_outstanding_burns == 1)
                                    fsm_devil_controller <= BFX_BURN_COMPLETION; 
                                else
                                    fsm_devil_controller <= DEVIL_DUMMY_REPLY;  
                            else begin
                                // Just one burn at a time r_status_BFX_BURNED
                                if(!i_active_devil_busy && !i_end_active_devil && !r_status_BFX_BURNED)
                                    fsm_devil_controller <= BFX_BURN; 
                                else
                                    fsm_devil_controller <= DEVIL_DUMMY_REPLY;
                            end
                        end
                        default : fsm_devil_controller <= DEVIL_DUMMY_REPLY;  // this should go to DEVIL_REPLY no???
                    endcase                                                      
                end
            DEVIL_LEAK_KEY: // 3
                begin 
                    if(r_pem_size == 0) 
                    begin 
                        r_pem_size <= `CL_LINE_BITS;
                        r_controller_araddr <= i_acaddr_snapshot;
                        fsm_devil_controller <= DEVIL_LEAK_KEY_READ;  
                        r_bram_addr <= 0; // BRAM Initial Address                                          
                    end
                    else 
                    begin
                        if(r_pem_size <= `PEM_SIZE) 
                        begin
                            r_pem_size <= r_pem_size + `CL_LINE_BITS;
                            r_controller_araddr <= r_controller_araddr + `CL_LINE_BYTES; // next CL
                            fsm_devil_controller <= DEVIL_LEAK_KEY_READ;                                           
                        end
                        else 
                        begin
                            r_pem_size <= 0;
                            fsm_devil_controller <= DEVIL_REPLY; 
                        end     
                    end                                                
                end
            DEVIL_LEAK_KEY_READ: //4
                begin 
                    // ReadNoSnoop , ardomain = 2'b00 and arsnoop = 4'b0000
                    r_controller_ardomain <= 2'b00;
                    r_controller_arsnoop  <= 4'b0000;

                    // trigger read snoop
                    r_active_func <= `READ_SNOOP; // Read Snoop

                    // Enable Read Snoop
                    r_read_snoop_en <= 1; 
                    r_trigger_active <= 1;

                     if(i_end_active_devil & r_trigger_active) begin
                        r_read_snoop_en <= 0; 
                        r_trigger_active  <= 0;
                        fsm_devil_controller <= DEVIL_LEAK_KEY_ST_BRAM;     
                    end
                    else
                        fsm_devil_controller <= fsm_devil_controller;                                       
                end
            DEVIL_LEAK_KEY_ST_BRAM: // 5
                begin 
                    r_trigger_bram_write <= 1;
                    r_bram_data <= i_cache_line_active_devil;

                    if(i_bram_end) begin
                        r_trigger_bram_write <= 0;
                        r_bram_addr <= r_bram_addr + 64; // cache line size
                        fsm_devil_controller <= DEVIL_LEAK_KEY;     
                    end
                    else
                        fsm_devil_controller <= fsm_devil_controller;                                       
                end
            DEVIL_POISON_ACTION:  // 6
                begin 
                    // Write Snoop Data
                    r_write_cache_line_active <= i_external_cache_line;  // (just to test)

                    // config write snoop
                    r_controller_awaddr <= i_external_l_awaddr_Data;
                    r_controller_awsnoop <= i_external_awsnoop_Data;
                    r_controller_ardomain <= 2'b10; // outer shareable

                    // trigger write snoop
                    r_active_func <= `WRITE_SNOOP; // Write Snoop

                    r_write_snoop_en <= 1; // En Write Snoop
                    r_trigger_active <= 1;

                    if(i_end_active_devil & r_trigger_active) begin
                        r_write_snoop_en <= 0; 
                        r_trigger_active  <= 0;
                        fsm_devil_controller <= DEVIL_REPLY; 
                    end
                    else
                        fsm_devil_controller <= fsm_devil_controller;                                                
                end
            DEVIL_TAMPER_CL: // 11  
                begin 
                    // Tamper CL with word granularity
                    r_save_cache_line[31+32*0:0+32*0]   <=  i_word_index & 16'b0000000000000001 ? i_external_cache_line[31+32*0:0+32*0]   : r_save_cache_line[31+32*0:0+32*0]; 
                    r_save_cache_line[31+32*1:0+32*1]   <=  i_word_index & 16'b0000000000000010 ? i_external_cache_line[31+32*1:0+32*1]   : r_save_cache_line[31+32*1:0+32*1];
                    r_save_cache_line[31+32*2:0+32*2]   <=  i_word_index & 16'b0000000000000100 ? i_external_cache_line[31+32*2:0+32*2]   : r_save_cache_line[31+32*2:0+32*2];
                    r_save_cache_line[31+32*3:0+32*3]   <=  i_word_index & 16'b0000000000001000 ? i_external_cache_line[31+32*3:0+32*3]   : r_save_cache_line[31+32*3:0+32*3];
                    r_save_cache_line[31+32*4:0+32*4]   <=  i_word_index & 16'b0000000000010000 ? i_external_cache_line[31+32*4:0+32*4]   : r_save_cache_line[31+32*4:0+32*4];
                    r_save_cache_line[31+32*5:0+32*5]   <=  i_word_index & 16'b0000000000100000 ? i_external_cache_line[31+32*5:0+32*5]   : r_save_cache_line[31+32*5:0+32*5];
                    r_save_cache_line[31+32*6:0+32*6]   <=  i_word_index & 16'b0000000001000000 ? i_external_cache_line[31+32*6:0+32*6]   : r_save_cache_line[31+32*6:0+32*6];
                    r_save_cache_line[31+32*7:0+32*7]   <=  i_word_index & 16'b0000000010000000 ? i_external_cache_line[31+32*7:0+32*7]   : r_save_cache_line[31+32*7:0+32*7];
                    r_save_cache_line[31+32*8:0+32*8]   <=  i_word_index & 16'b0000000100000000 ? i_external_cache_line[31+32*8:0+32*8]   : r_save_cache_line[31+32*8:0+32*8];
                    r_save_cache_line[31+32*9:0+32*9]   <=  i_word_index & 16'b0000001000000000 ? i_external_cache_line[31+32*9:0+32*9]   : r_save_cache_line[31+32*9:0+32*9];
                    r_save_cache_line[31+32*10:0+32*10] <=  i_word_index & 16'b0000010000000000 ? i_external_cache_line[31+32*10:0+32*10] : r_save_cache_line[31+32*10:0+32*10];  
                    r_save_cache_line[31+32*11:0+32*11] <=  i_word_index & 16'b0000100000000000 ? i_external_cache_line[31+32*11:0+32*11] : r_save_cache_line[31+32*11:0+32*11];  
                    r_save_cache_line[31+32*12:0+32*12] <=  i_word_index & 16'b0001000000000000 ? i_external_cache_line[31+32*12:0+32*12] : r_save_cache_line[31+32*12:0+32*12];  
                    r_save_cache_line[31+32*13:0+32*13] <=  i_word_index & 16'b0010000000000000 ? i_external_cache_line[31+32*13:0+32*13] : r_save_cache_line[31+32*13:0+32*13];  
                    r_save_cache_line[31+32*14:0+32*14] <=  i_word_index & 16'b0100000000000000 ? i_external_cache_line[31+32*14:0+32*14] : r_save_cache_line[31+32*14:0+32*14];  
                    r_save_cache_line[31+32*15:0+32*15] <=  i_word_index & 16'b1000000000000000 ? i_external_cache_line[31+32*15:0+32*15] : r_save_cache_line[31+32*15:0+32*15];     
                    
                    fsm_devil_controller <= DEVIL_REPLY;  
                end
            DEVIL_DELAY_CR: // 12 
                begin 
                    // Wait some cycles to respond (delay = delay_reg)
                    if(i_delay_reg == 0 || r_counter == (i_delay_reg-1) )
                    begin
                        // Dummy Reply
                        fsm_devil_controller <= DEVIL_REPLY;  
                        r_counter <= 0;
                    end
                    else
                    begin
                        r_counter <= r_counter + 1;
                        fsm_devil_controller <= fsm_devil_controller;
                    end                                
                end
            DEVIL_DEANON_ADDR: // 13  
                begin 
                    r_output_addr <= i_acaddr_snapshot;
                    r_deanon_counter <= r_deanon_counter + 1;
                    fsm_devil_controller <= DEVIL_REPLY;  
                end
            DEVIL_DETECT_SNOOP: // 14
                begin 
                    if( (
                           (i_acsnoop_snapshot == `READONCE             && i_sneak_target_snoop[0] )
                        || (i_acsnoop_snapshot == `READSHARED           && i_sneak_target_snoop[1] )
                        || (i_acsnoop_snapshot == `READCLEAN            && i_sneak_target_snoop[2] )
                        || (i_acsnoop_snapshot == `READNOTSHAREDDIRTY   && i_sneak_target_snoop[3] )
                        || (i_acsnoop_snapshot == `READUNIQUE           && i_sneak_target_snoop[4] )
                        || (i_acsnoop_snapshot == `CLEANUNIQUE          && i_sneak_target_snoop[5] )
                        || (i_acsnoop_snapshot == `MAKEUNIQUE           && i_sneak_target_snoop[6] )
                        || (i_acsnoop_snapshot == `CLEANSHARED          && i_sneak_target_snoop[7] )
                        || (i_acsnoop_snapshot == `CLEANINVALID         && i_sneak_target_snoop[8] )
                        || (i_acsnoop_snapshot == `MAKEINVALIDE         && i_sneak_target_snoop[9] )
                        ) && ((i_acaddr_snapshot[31:0] >= i_sneak_target_addr[31:0]) && (i_acaddr_snapshot[31:0] < (i_sneak_target_addr[31:0] + i_sneak_target_size[31:0]))))
                    begin
                        r_target_snoop_detected <= 1;
                        if(i_sneak_en)
                            fsm_devil_controller <= DEVIL_SNEAK_SNOOP;  
                        else
                            fsm_devil_controller <= DEVIL_REPLY;  
                    end
                    else
                    begin
                        fsm_devil_controller <= DEVIL_REPLY;  
                    end                                
                end
            DEVIL_SNEAK_SNOOP:  // 15
                begin 
                    // ReadNoSnoop , ardomain = 2'b00 and arsnoop = 4'b0000
                    // r_controller_araddr <= i_external_l_araddr_Data;
                    // r_controller_arsnoop  <= i_external_arsnoop_Data;
                    r_controller_araddr <= i_sneak_addr;
                    r_controller_arsnoop <= i_sneak_snoop;
                    r_controller_ardomain <=  2'b10; // outer shareable

                    // trigger read snoop
                    r_active_func <= `READ_SNOOP; // Read Snoop

                    // Enable Read Snoop
                    r_read_snoop_en <= 1; 
                    r_trigger_active <= 1;

                    if(i_active_r_phase) begin
                        fsm_devil_controller <= DEVIL_SNEAK_REPLY;     
                    end
                    else
                        fsm_devil_controller <= fsm_devil_controller;                                       
                end
            DEVIL_SNEAK_REPLY:  // 16
                begin 
                    r_trigger_reply <= 1;

                    r_passive_func <= `DATA_REPLY;
                    r_write_cache_line_passive <= 32'hF0F0_F0F0; // send dummy data

                    // Commented because the monitor is not working properly when
                    // with the sneak snoop / redirect writes features, because 
                    // they are both using the active devil. The monitor uses the
                    // active devil in a blocking way and the sneak snoop / redirect
                    // writes requires a non-blocking opertion. 
                    // if(w_mon_en) begin
                    //     r_passive_func <= `DATA_REPLY;
                    //     r_write_cache_line_passive <= r_save_cache_line; 
                    // end
                    // else
                    //     r_passive_func <= `DUMMY_REPLY;

                    // just for test porpuses
                    // if(i_end_active_devil) begin
                    if(i_end_reply && r_trigger_reply) begin
                        // r_read_snoop_en <= 0; // just for test porpuses
                        r_trigger_active  <= 0;
                        fsm_devil_controller <= DEVIL_END_OP;     
                    end
                    else
                        fsm_devil_controller <= fsm_devil_controller;                                               
                end
            DEVIL_ISSUE_SNOOP:  // 18
                begin 
                    // ReadNoSnoop , ardomain = 2'b00 and arsnoop = 4'b0000
                    r_controller_araddr <= i_sneak_addr;
                    r_controller_arsnoop <= i_sneak_snoop;
                    r_controller_ardomain <=  2'b10; // outer shareable

                    // trigger read snoop
                    r_active_func <= `READ_SNOOP; // Read Snoop

                    // Enable Read Snoop
                    r_read_snoop_en <= 1; 
                    r_trigger_active <= 1;

                    // just for test porpuses
                    // if(i_end_active_devil) begin
                    if(r_trigger_active) begin
                        // r_read_snoop_en <= 0; // just for test porpuses
                        r_trigger_active  <= 0;
                        fsm_devil_controller <= DEVIL_END_OP;     
                    end
                    else
                        fsm_devil_controller <= fsm_devil_controller;                                       
                end
            DEVIL_REDIRECT: 
                begin
                    if(w_addr_filter) begin
                        fsm_devil_controller <= DEVIL_REDIRECT_READ; 
                    end
                    else
                        fsm_devil_controller <= DEVIL_DUMMY_REPLY;
                end
            DEVIL_REDIRECT_READ: 
                begin
                    // ReadNoSnoop , ardomain = 2'b00 and arsnoop = 4'b0000
                    r_controller_araddr <= i_acaddr_snapshot;
                    r_controller_arsnoop <= 4'b0000; 
                    // r_controller_ardomain <= 2'b10; // outer shareable
                    r_controller_ardomain <= 2'b00; // 

                    // trigger read snoop
                    r_active_func <= `READ_SNOOP; // Read snoop
                    
                    // Enable Read Snoop
                    r_trigger_active <= 1;
                    r_read_snoop_en <= 1; // Enable Read Snoop (internal trigger)

                     if(i_end_active_devil & r_trigger_active) begin
                        r_read_snoop_en <= 0; 
                        r_trigger_active  <= 0;
                        fsm_devil_controller <= DEVIL_REPLY; 
                    end
                    else
                        fsm_devil_controller <= fsm_devil_controller; 
                end
            BFX_SIGNATURE: 
                begin
                    if(!r_status_BFX_READY) begin
                        r_bfx_vetted_code_addr <= r_controller_araddr;
                        r_status_BFX_READY <= 1;
                        fsm_devil_controller <= DEVIL_REPLY;  
                    end else
                        fsm_devil_controller <= DEVIL_REPLY;
                end
            BFX_MONITOR_VETTED_CODE: 
                begin
                    // Perform a specualtive read on Decim to increase performance
                    // if the authentication fails, we discard the decim data.

                    // ---------------------------------------------------------
                    // Decim Read
                    // ---------------------------------------------------------
                    // Decim ADDR + data offset
                    r_decim_araddr  <= {i_h_araddr, i_l_araddr}+(i_bfx_read_offset&~6'b11_1111); // cache line aligned 
                    r_trans_type    <= `READ;
                    r_decim_trigger <= 1;
                    r_decim_read_en <= 1;

                    // ---------------------------------------------------------
                    // Vetted Code Read
                    // ---------------------------------------------------------
                    // ReadNoSnoop , ardomain = 2'b00 and arsnoop = 4'b0000
                    r_controller_araddr <= i_acaddr_snapshot;
                    r_controller_arsnoop <= 4'b0000; 
                    r_controller_ardomain <= 2'b00; 

                    // trigger read snoop
                    r_active_func <= `READ_SNOOP; // Read snoop
                    
                    // Enable Read Snoop
                    r_trigger_active <= 1;
                    r_read_snoop_en <= 1; // Enable Read Snoop (internal trigger)

                    if((i_end_active_devil & r_trigger_active) && (i_decim_end & r_decim_trigger)) begin
                        r_decim_trigger <= 0;
                        r_decim_read_en <= 0;
                        r_read_snoop_en <= 0; 
                        r_trigger_active  <= 0;
                        fsm_devil_controller <= BFX_MONITOR_VETTED_CODE_READ; 
                    end
                    else
                        fsm_devil_controller <= fsm_devil_controller; 
                end
            BFX_MONITOR_VETTED_CODE_READ:
                begin
                // Check if siganture matches
                if(i_cache_line_active_devil[(4*32-1):0] ==  {i_signature_3, i_signature_2, i_signature_1, i_signature_0}) begin
                    // fake hit - Inject cache line
                    r_save_cache_line <= i_decim_read_cache_line;   
                    fsm_devil_controller <= DEVIL_REPLY;  
                end
                else // Miss
                    fsm_devil_controller <= DEVIL_DUMMY_REPLY;  
                end
            BFX_INJECT_DATA_POOL_0: 
                begin 
                    mvc_req.data_base_addr          <= {i_h_araddr, i_l_araddr};
                    mvc_req.data_offset             <= (i_bfx_read_offset&~6'b11_1111); // cache line aligned
                    mvc_req.burn_acaddr             <= (r_bfx_vetted_code_addr+i_base_addr_reg+12'h100); // burn POOL 1
                    mvc_req.vetted_code_base_addr   <= '0;
                    mvc_req.vetted_code_offset      <= '0;

                    if(req_ready) begin 
                        fsm_devil_controller <= DEVIL_REPLY;
                    end 
                end
            BFX_INJECT_DATA_POOL_1: 
                begin 
                    mvc_req.data_base_addr          <= {i_h_araddr, i_l_araddr};
                    mvc_req.data_offset             <= (i_bfx_read_offset&~6'b11_1111); // cache line aligned
                    mvc_req.burn_acaddr             <= (r_bfx_vetted_code_addr+i_base_addr_reg); // burn POOL 0
                    mvc_req.vetted_code_base_addr   <= '0;
                    mvc_req.vetted_code_offset      <= '0;

                    if(req_ready) begin 
                        fsm_devil_controller <= DEVIL_REPLY;
                    end 
                end
            BFX_BURN: 
                begin
                    // ReadNoSnoop , ardomain = 2'b00 and arsnoop = 4'b0000
                    r_controller_araddr <= (r_bfx_vetted_code_addr+i_base_addr_reg);
                    // r_controller_arsnoop <= `MAKEINVALIDE; 
                    r_controller_arsnoop <= i_external_arsnoop_Data; 
                    r_controller_ardomain <= 2'b10; // outer shareable

                    // trigger read snoop
                    r_active_func <= `READ_SNOOP; // Read snoop
                    
                    // Enable Read Snoop
                    r_trigger_active <= 1;
                    r_read_snoop_en <= 1; // Enable Read Snoop (internal trigger)

                    // This needs to be non-blocking, because we need to keep
                    // dealing with the incoming snoops, while this has not yet
                    // received a response. If we block, we will not be able to
                    // respond to incoming snoops, and the system will freeze.
                    if(r_trigger_active) begin
                        fsm_devil_controller <= DEVIL_DUMMY_REPLY; 
                        r_outstanding_burns <= 1;
                    end
                    else
                        fsm_devil_controller <= fsm_devil_controller; 
                end
            BFX_BURN_COMPLETION:
                begin
                    r_outstanding_burns <= 0;
                    r_read_snoop_en <= 0; 
                    r_trigger_active  <= 0;
                    r_status_BFX_BURNED <= 1;
                    fsm_devil_controller <= DEVIL_DUMMY_REPLY; 
                end
            DEVIL_REPLY:  // 7
                begin 
                    r_trigger_active <=  0;
                    r_write_snoop_en <= 0;
                    r_trigger_reply <= 1;
                    
                    if(w_mon_en || i_redirect_reads_en || i_control_BFX_EN) begin
                        r_passive_func <= `DATA_REPLY;
                        if(w_mon_en || i_control_BFX_EN) 
                            r_write_cache_line_passive <= r_save_cache_line; 
                        else
                            r_write_cache_line_passive <= i_cache_line_active_devil; 
                    end
                    else
                        r_passive_func <= `DUMMY_REPLY;

                    if(i_end_reply && r_trigger_reply)
                        if(i_cmd[3:0] == `CMD_HOLD && r_target_snoop_detected)
                            fsm_devil_controller <= DEVIL_ISSUE_SNOOP; 
                        else
                            fsm_devil_controller <= DEVIL_END_OP; 
                    else
                        fsm_devil_controller <= fsm_devil_controller;                                               
                end
            DEVIL_DUMMY_REPLY:  // 17
                begin 
                    r_trigger_reply <= 1;
                    r_passive_func <= `DUMMY_REPLY;

                    if(i_end_reply && r_trigger_reply)
                        fsm_devil_controller <= DEVIL_END_OP; 
                    else
                        fsm_devil_controller <= fsm_devil_controller;                                               
                end
            DEVIL_END_OP:  // 8
                begin 
                    r_trigger_reply <= 0;
                    fsm_devil_controller <= DEVIL_IDLE;                                                  
                end
            default :                                                                
                begin                                                                  
                    fsm_devil_controller <= DEVIL_IDLE;                                     
                end                                                                    
            endcase            
        end
    end        

// Instantiation Passive devil module
    match_pattern #(
		.CL_SIZE(64)
    ) match_pattern_inst(
        .i_pattern(r_pattern),
        .i_pattern_size(r_pattern_size),
        // .i_cache_line(w_test_i_cache_line_active_devil),
        .i_cache_line(i_cache_line_active_devil),
        .i_trigger(r_match_pattern_trigger),
        .o_full_match(w_full_match),
        .o_partial_match(w_partial_match),
        .o_match_offset(w_match_offset),
        .o_op_end(w_op_end)
    );

// New BFX Controller. For now I'm doing a bypass to have the functionalities of
// the hold controller, but the goal is to progressably switch to the arch of the
// new controller
// Instantiation of devil-controller module
    bfx_controller #(
        .mi_read_req_t     ( mi_read_req_t     ),
        .mi_read_resp_t    ( mi_read_resp_t    ),
        .mi_ar_chan_t      ( mi_ar_chan_t      ),
        .mi_r_chan_t       ( mi_r_chan_t       ),
        .mi_write_req_t    ( mi_write_req_t    ),
        .mi_write_data_t   ( mi_write_data_t   ),
        .mi_write_resp_t   ( mi_write_resp_t   ),
        .mi_aw_chan_t      ( mi_aw_chan_t      ),
        .mi_w_chan_t       ( mi_w_chan_t       ),
        .mi_b_chan_t       ( mi_b_chan_t       ),
        .ci_read_req_t     ( ci_read_req_t     ),
        .ci_read_resp_t    ( ci_read_resp_t    ),
        .acaddr_t          ( acaddr_t          ),
        .addr_t            ( addr_t            ),
        .cache_line_t      ( cache_line_t      )
    ) i_bfx_controller(
        .clk_i      (ace_aclk),
        .rst_ni     (ace_aresetn),

        .req_ready_o    (req_ready),
        .req_valid_i    (req_valid),
        .mvc_req_i      (mvc_req),

        //****************************** Memory Interface  *********************
        // Output - Read Request
        .read_req_ready_i   ( read_req_ready_i    ),
        .read_req_valid_o   ( read_req_valid_o    ),
        .read_req_o         ( read_req_o          ),
        // Input - Read Response (Including Data)
        .read_resp_ready_o  ( read_resp_ready_o   ),
        .read_resp_valid_i  ( read_resp_valid_i   ),
        .read_resp_i        ( read_resp_i         ),
        // // Output - Write Request
        // .write_req_ready_i  ( write_req_ready   ),
        // .write_req_valid_o  ( write_req_valid   ),
        // .write_req_o        ( write_req         ),
        // // Output - Write Data
        // .write_data_ready_i ( write_data_ready  ),
        // .write_data_valid_o ( write_data_valid  ),
        // .write_data_o       ( write_data        ),
        // // Input - Write Response
        // .write_resp_ready_o ( write_resp_ready  ),
        // .write_resp_valid_i ( write_resp_valid  ),
        // .write_resp_i       ( write_resp        )

        //****************************** Coherent Interface  *******************
        // Output [<bfx_controller> 2 <top_module>] - Snoop Request
        .brn_req_ready_i    ( brn_req_ready_i ),
        .brn_req_valid_o    ( brn_req_valid_o ),
        .brn_req_o          ( brn_req_o       ),
        // Input [<top_module> 2 <bfx_controller>] - Snoop Response 
        .brn_resp_ready_o   ( brn_resp_ready_o),
        .brn_resp_valid_i   ( brn_resp_valid_i),
        .brn_resp_i         ( brn_resp_i      )
    );

endmodule
