module issueEvict #(
    parameter type instr_t                = logic,
    parameter type resp_t                 = logic,
    parameter type data_transfer_t        = logic,  
    parameter int unsigned ACE_ADDR_SIZE  = 44,  
    parameter int unsigned BUS_WIDTH      = 16,
    parameter int unsigned BUS_WIDTH_LOG2 = $clog2(BUS_WIDTH)
) (
    // Global Signals
    input  logic            clk_i,
    input  logic            rst_ni,
    // Controller Interface
    bfx_instr_if.slave      instr_if,    
    // Coherent Write Interface
    bfx_ci_wu_if.master     ci_wu_if,

    // Debug signals
    output logic [1:0]      state_o
);

    typedef enum logic [1:0] {
        IDLE,
        REQ,
        RESP,
        DONE
    } state_t;

    state_t state_q, state_n;

    instr_t instr_q, instr_n;

    logic resp_q, resp_n;

    assign state_o = state_q;

    // State Logic
    always_comb begin
        // Default values
        instr_n = instr_q;
        resp_n = resp_q;

        instr_if.req_ready = 1'b0;
        instr_if.resp_valid = 1'b0;
        instr_if.resp_info = '0;
        
        ci_wu_if.write_req_valid = 1'b0;
        ci_wu_if.write_req = '0;
        ci_wu_if.write_data_valid = 1'b0;
        ci_wu_if.write_data = '0;
        ci_wu_if.write_resp_ready = 1'b0;

        unique case(state_q)
        IDLE: begin
            instr_if.req_ready = 1'b1;
            instr_n = instr_if.req_instr;
        end
        REQ: begin
            ci_wu_if.write_req_valid = 1'b1;
            // Config Write Request
            ci_wu_if.write_req.awid = '0;
            ci_wu_if.write_req.awprot = instr_q.attr;
            ci_wu_if.write_req.awbar = 2'b00;
            ci_wu_if.write_req.awcache = 4'b1111; // Normal Non-Cacheable
            ci_wu_if.write_req.if_id = bfx_ci_pkg::BFX_CONTROLLER_ID;
            ci_wu_if.write_req.awaddr = instr_q.addr[ACE_ADDR_SIZE-1:0] & ~(BUS_WIDTH-1); // ?
            ci_wu_if.write_req.awsize = 3'b100; // Bus-Width
            ci_wu_if.write_req.awlen  = 8'h3; // Cache-line Size
            ci_wu_if.write_req.awsnoop = 3'b100;
            ci_wu_if.write_req.awdomain = 2'b10; // Outter-Shareable
        end
        RESP: begin
            // Wait for Write Response
            ci_wu_if.write_resp_ready = 1'b1;
            resp_n = ci_wu_if.write_resp.fail;
        end
        DONE: begin
            instr_if.resp_valid = 1'b1;
            instr_if.resp_info.resp_type = 2'b10;
            instr_if.resp_info.error = resp_q;
        end
        default: begin
            // Default values
        end
        endcase
    end

    // Transition Logic
    always_comb begin
        state_n = state_q;

        unique case(state_q)
        IDLE: begin
            if (instr_if.req_valid) state_n = REQ;
        end
        REQ: begin
            if (ci_wu_if.write_req_ready) state_n = RESP;
        end
        RESP: begin
            if (ci_wu_if.write_resp_valid) state_n = DONE;
        end
        DONE: begin
            if (instr_if.resp_ready) state_n = IDLE;
        end
        default: state_n = IDLE;
        endcase
    end

    always_ff @(posedge clk_i or negedge rst_ni) begin
        if (!rst_ni) begin
            state_q <= IDLE;
            instr_q <= '0;
            resp_q <= '0; 
        end
        else begin
            state_q <= state_n;
            instr_q <= instr_n;
            resp_q <= resp_n;
        end
    end  

endmodule