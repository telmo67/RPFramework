
module snoop_handler_reply #(
    parameter type ci_cr_resp_t = logic,
    parameter type ci_cd_resp_t = logic,
    parameter type snp_resp_t = logic
) ( 
    input  logic        clk_i,
    input  logic        rst_ni,
    
    // Input Channel - Reply Request
    output logic        reply_req_ready_o,
    input  logic        reply_req_valid_i,
    input  snp_resp_t   reply_req_i,
    // Input Channel - Reply Resp
    input  logic        reply_resp_ready_i,
    output logic        reply_resp_valid_o,

    // Output - CR Channel  
    input  logic        cr_resp_ready_i,
    output logic        cr_resp_valid_o,
    output ci_cr_resp_t cr_resp_o,
    // Output - CD Channel  
    input  logic        cd_resp_ready_i,
    output logic        cd_resp_valid_o,
    output ci_cd_resp_t cd_resp_o

    // debug signals
    //output logic [1:0]      state_o
);

    typedef enum logic [1:0] {
        IDLE,
        CR_REPLY,
        CD_REPLY,
        SNOOP_RESP
    } state_t;

    state_t state_n, state_q;
    snp_resp_t reply_req_n, reply_req_q;

    //assign state_o = state_q;

    // stage logic
    always_comb begin
        // Default Values
        reply_req_ready_o   = '0;
        reply_resp_valid_o  = '0;
        cr_resp_valid_o     = '0;
        cd_resp_valid_o     = '0;

        cr_resp_o = '0;
        cd_resp_o = '0;

        reply_req_n = reply_req_q;

        unique case (state_q)
        IDLE: begin
            reply_req_ready_o = 1'b1;
            reply_req_n = reply_req_i;
        end
        CR_REPLY: begin
            cr_resp_valid_o = 1'b1;
            cr_resp_o.crresp = reply_req_q.crresp;
        end
        CD_REPLY: begin
            cd_resp_valid_o = 1'b1;
            cd_resp_o.cache_line = reply_req_q.cache_line;
        end
        SNOOP_RESP: begin
            reply_resp_valid_o = 1'b1;
        end
        default: ;
        endcase
    end

    // Next stage logic
    always_comb begin
        state_n = state_q;

        unique case (state_q)
        IDLE: begin
            if (reply_req_valid_i) state_n = CR_REPLY;
            else state_n = state_q;
        end
        CR_REPLY: begin
            // Only do CD_REPLY if we pass data, i.e., crresp[0] == 1
            if (cr_resp_ready_i && reply_req_q.crresp[0]) state_n = CD_REPLY;
            else if (cr_resp_ready_i) state_n = SNOOP_RESP;
            else state_n = state_q; 
        end
        CD_REPLY: begin
            if (cd_resp_ready_i) state_n = SNOOP_RESP;
            else state_n = state_q;
        end
        SNOOP_RESP: begin
            if (reply_resp_ready_i) state_n = IDLE;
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
        end else begin
            state_q     <= state_n;
            reply_req_q <= reply_req_n;
        end
    end
    
endmodule
