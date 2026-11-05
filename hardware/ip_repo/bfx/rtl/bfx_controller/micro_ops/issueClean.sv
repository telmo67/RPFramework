module issueClean #(
    parameter type instr_t                = logic,
    parameter type resp_t                 = logic,
    parameter type resp_type_t            = logic,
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
    // Coherent Read Interface
    bfx_ci_ru_if.master     ci_ru_if,

    // Debug signals
    output logic [1:0]      state_o
);

    import isa_pkg::cln_type_t;

    typedef enum logic [1:0] {
        IDLE,
        REQ,
        RESP,
        DONE
    } state_t;

    state_t state_q, state_n;

    instr_t instr_q, instr_n;
    
    resp_t resp_q, resp_n;

    assign state_o = state_q;

    // State Logic
    always_comb begin
        // Default values
        instr_n = instr_q;
        resp_n = resp_q;

        instr_if.req_ready = 1'b0;
        instr_if.resp_valid = 1'b0;
        instr_if.resp_info.resp_type = 2'b00;
        instr_if.resp_info.data = '0;
        instr_if.resp_info.error = 1'b0;
        ci_ru_if.read_req_valid = 1'b0;
        ci_ru_if.read_req = '0;
        ci_ru_if.read_resp_ready = 1'b0;

        unique case(state_q)
        IDLE: begin
            instr_if.req_ready = 1'b1;
            instr_n = instr_if.req_instr;
        end
        REQ: begin
            ci_ru_if.read_req_valid = 1'b1;
            // Config Read Request
            ci_ru_if.read_req.arid = '0;
            ci_ru_if.read_req.arbar = 2'b00;
            ci_ru_if.read_req.arprot = instr_q.attr;
            ci_ru_if.read_req.arcache = 4'b1111;
            ci_ru_if.read_req.if_id = bfx_ci_pkg::BFX_CONTROLLER_ID;
            // Calculate Aligned Address
            ci_ru_if.read_req.araddr = instr_q.addr[ACE_ADDR_SIZE-1:0] & ~(BUS_WIDTH-1);
            // Compute Size and Len for the Transaction
            ci_ru_if.read_req.arsize = 3'b100; // Bus-Width
            ci_ru_if.read_req.arlen  = 8'h3; // Cache-line Size
            ci_ru_if.read_req.ardomain = 2'b10;
            // Descriminate between Read Snoop Types
            unique case (instr_q.i_type)
                isa_pkg::CleanUnique: begin
                    ci_ru_if.read_req.arsnoop = 4'b1011;
                end
                isa_pkg::CleanShared: begin
                    ci_ru_if.read_req.arsnoop = 4'b1000;
                end
                isa_pkg::CleanInvalid: begin
                    ci_ru_if.read_req.arsnoop = 4'b1001;
                end
                default: begin
                    ci_ru_if.read_req.arsnoop = 4'b1011;
                end
            endcase
        end
        RESP: begin
            // Wait for Response
            ci_ru_if.read_resp_ready = 1'b1;
            resp_n = ci_ru_if.read_resp.resp;
        end
        DONE: begin
            instr_if.resp_valid = 1'b1;
            instr_if.resp_info.resp_type = 2'b10;
            instr_if.resp_info.error = resp_q[1];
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
            if (ci_ru_if.read_req_ready) state_n = RESP;
        end
        RESP: begin
            if (ci_ru_if.read_resp_valid) state_n = DONE;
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