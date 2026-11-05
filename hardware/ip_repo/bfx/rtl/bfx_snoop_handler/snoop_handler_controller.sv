
module snoop_handler_controller #(
    parameter type ci_ac_req_t = logic,
    parameter type snp_resp_t = logic,
    parameter type snp_req_t = logic
) ( 
    input  logic        clk_i,
    input  logic        rst_ni,

    // Input Channel - AC Request
    output logic        ac_req_ready_o,
    input  logic        ac_req_valid_i,
    input  ci_ac_req_t  ac_req_i,
    
    // Output - Snoop Request
    input  logic        snp_req_ready_i,
    output logic        snp_req_valid_o,
    output snp_req_t    snp_req_o,
    // Input - Snoop Response
    output logic        snp_resp_ready_o,
    input  logic        snp_resp_valid_i,
    input  snp_resp_t   snp_resp_i,
    
    // Output Channel - Reply Request
    input  logic        reply_req_ready_i,
    output logic        reply_req_valid_o,
    output snp_resp_t   reply_req_o,
    // Input Channel - Reply Resp
    output logic        reply_resp_ready_o,
    input  logic        reply_resp_valid_i,

    // Output Channel - DVM Request
    input  logic        dvm_req_ready_i,
    output logic        dvm_req_valid_o,
    output ci_ac_req_t  dvm_req_o,
    // Input Channel - DVM Resp
    output logic        dvm_resp_ready_o,
    input  logic        dvm_resp_valid_i,

    // Sideband Signals
    // Signal to selects between the snoop reply or the dvm reply
    output logic        dvm_o,
    input  logic        bfx_en_i,
    // Signal to block coherent requests during snoop response phases
    output logic        busy_o

    // debug signals
    //output logic [2:0]  state_o

);

    typedef enum logic [2:0] {
        IDLE,
        SNOOP_REQ,
        SNOOP_RESP,
        SNOOP_REPLY,
        SNOOP_WAIT_REPLY,
        DVM_REPLY,
        DVM_WAIT_REPLY
    } state_t;

    state_t state_n, state_q;
    snp_resp_t reply_req_n, reply_req_q;
    ci_ac_req_t ac_req_n, ac_req_q;

    //assign state_o = state_q;
    assign busy_o = state_q != IDLE;

    // stage logic
    always_comb begin
        // Default Values
        ac_req_ready_o      = '0;
        snp_req_valid_o     = '0;
        snp_resp_ready_o    = '0;
        reply_req_valid_o   = '0;
        reply_resp_ready_o  = '0;
        dvm_req_valid_o     = '0;
        dvm_resp_ready_o    = '0;
        dvm_o               = '0;

        snp_req_o   = '0;
        reply_req_o = '0;
        dvm_req_o   = '0;

        reply_req_n = reply_req_q;

        ac_req_n  = ac_req_q;
        
        unique case (state_q)
        IDLE: begin
            ac_req_ready_o = 1'b1;
            ac_req_n = ac_req_i;
            reply_req_n = '0; // Dummy Reply by default
        end
        SNOOP_REQ: begin
            snp_req_valid_o = 1'b1;
            snp_req_o = ac_req_q;
        end
        SNOOP_RESP: begin 
            snp_resp_ready_o = 1'b1;
            reply_req_n = snp_resp_i;
        end
        SNOOP_REPLY: begin
            reply_req_valid_o = 1'b1;
            reply_req_o = reply_req_q;
        end
        SNOOP_WAIT_REPLY: begin
            reply_resp_ready_o = 1'b1;
        end
        DVM_REPLY: begin
            dvm_req_valid_o = 1'b1;
            dvm_req_o = ac_req_q;
            dvm_o = 1'b1;
        end
        DVM_WAIT_REPLY: begin
            dvm_resp_ready_o = 1'b1;
            dvm_o = 1'b1;
        end
        default: ;
        endcase
    end

    // Next stage logic
    always_comb begin
        state_n = state_q;

        unique case (state_q)
        IDLE: begin
            if (ac_req_valid_i && ac_req_i.acsnoop != ace_pkg::DVMMESSAGE ) begin 
                state_n = SNOOP_REQ;
            end 
            else if (ac_req_valid_i) state_n = DVM_REPLY;
            else state_n = state_q;
        end
        SNOOP_REQ: begin
            if (snp_req_ready_i) state_n = SNOOP_RESP;
            else state_n = state_q;
        end
        SNOOP_RESP: begin
            if (snp_resp_valid_i) state_n = SNOOP_REPLY;
            else state_n = state_q;
        end
        SNOOP_REPLY: begin
            if (reply_req_ready_i) state_n = SNOOP_WAIT_REPLY;
            else state_n = state_q;
        end
        SNOOP_WAIT_REPLY: begin
            if (reply_resp_valid_i) state_n = IDLE;
            else state_n = state_q;
        end
        DVM_REPLY: begin
            if (dvm_req_ready_i) state_n = DVM_WAIT_REPLY;
            else state_n = state_q;
        end
        DVM_WAIT_REPLY: begin
            if (dvm_resp_valid_i) state_n = IDLE;
            else state_n = state_q;
        end
        default: begin
            state_n = IDLE;
        end
        endcase
    end

    // Sequential process
    always_ff @(posedge clk_i or negedge rst_ni) begin
        if (!rst_ni) begin
        state_q     <= IDLE;
        reply_req_q <= '0;
        ac_req_q    <= '0;
        end else begin
        state_q     <= state_n;
        reply_req_q <= reply_req_n;
        ac_req_q    <= ac_req_n;
        end
    end

endmodule
