module issueBrr #(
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
    // Coherent Read Interface
    bfx_ci_ru_if.master     ci_ru_if,
    // Coherent Write Interface
    bfx_ci_wu_if.master     ci_wu_if,

    // Debug signals
    output logic [1:0]      state_o
);

    import isa_pkg::brr_type_t;

    typedef enum logic [1:0] {
        IDLE,
        REQ,
        RESP,
        DONE
    } state_t;

    state_t state_q, state_n;

    instr_t instr_q, instr_n;

    resp_t read_resp_q, read_resp_n;
    logic write_resp_q, write_resp_n;

    logic read_req_ack_q, read_req_ack_n;
    logic read_resp_ack_q, read_resp_ack_n;
    logic write_req_ack_q, write_req_ack_n;
    logic write_resp_ack_q, write_resp_ack_n;

    assign state_o = state_q;

    // State Logic
    always_comb begin
        // Default values
        read_req_ack_n = read_req_ack_q;
        write_req_ack_n = write_req_ack_q;
        read_resp_ack_n = read_resp_ack_q;
        write_resp_ack_n = write_resp_ack_q;

        instr_n = instr_q;
        read_resp_n = read_resp_q;
        write_resp_n = write_resp_q;

        instr_if.req_ready = 1'b0;
        instr_if.resp_valid = 1'b0;
        instr_if.resp_info = '0;
        
        ci_ru_if.read_req_valid = 1'b0;
        ci_ru_if.read_req = '0;
        ci_ru_if.read_resp_ready = 1'b0;
        
        ci_wu_if.write_req_valid = 1'b0;
        ci_wu_if.write_req = '0;
        ci_wu_if.write_data_valid = 1'b0;
        ci_wu_if.write_data = '0;
        ci_wu_if.write_resp_ready = 1'b0;

        unique case(state_q)
        IDLE: begin
            instr_if.req_ready = 1'b1;
            instr_n = instr_if.req_instr;

            read_req_ack_n = 1'b0;
            write_req_ack_n = 1'b0;
            read_resp_ack_n = 1'b0;
            write_resp_ack_n = 1'b0;
        end
        REQ: begin
            ci_ru_if.read_req_valid = !read_req_ack_q;
            ci_wu_if.write_req_valid = !write_req_ack_q;
            // Barrier type
            unique case (instr_q.i_type)
                isa_pkg::MemBarrier: begin
                    ci_ru_if.read_req.arbar = 2'b01;
                    ci_wu_if.write_req.awbar = 2'b01;
                end
                isa_pkg::SyncBarrier: begin
                    ci_ru_if.read_req.arbar = 2'b11;
                    ci_wu_if.write_req.awbar = 2'b11;
                end
                default: begin
                    ci_ru_if.read_req.arbar = 2'b01; 
                    ci_wu_if.write_req.awbar = 2'b01;
                end
            endcase
            // Config Read Request
            ci_ru_if.read_req.arid = '0;
            ci_ru_if.read_req.arprot = instr_q.attr;
            ci_ru_if.read_req.arcache = 4'b0010; // Normal Non-Cacheable
            ci_ru_if.read_req.if_id = bfx_ci_pkg::BFX_CONTROLLER_ID;
            ci_ru_if.read_req.araddr = '0;
            ci_ru_if.read_req.arsize = 3'b100; // Bus-Width
            ci_ru_if.read_req.arlen = '0; // Must be all zeros
            ci_ru_if.read_req.arsnoop = 4'b0000;
            ci_ru_if.read_req.ardomain = 2'b10; // Outter-Shareable
            // Config Write Request
            ci_wu_if.write_req.awid = '0;
            ci_wu_if.write_req.awprot = instr_q.attr;
            ci_wu_if.write_req.awcache = 4'b0010; // Normal Non-Cacheable
            ci_wu_if.write_req.if_id = bfx_ci_pkg::BFX_CONTROLLER_ID;
            ci_wu_if.write_req.awaddr = '0;
            ci_wu_if.write_req.awsize = 3'b100;
            ci_wu_if.write_req.awlen = '0; // Must be all zeros
            ci_wu_if.write_req.awsnoop = 3'b000;
            ci_wu_if.write_req.awdomain = 2'b10; // Outter-Shareable


            if (ci_ru_if.read_req_valid & ci_ru_if.read_req_ready)
                read_req_ack_n = 1'b1;
            if (ci_wu_if.write_req_valid & ci_wu_if.write_req_ready)
                write_req_ack_n = 1'b1;
        end
        RESP: begin
            // Wait for Read Response
            ci_ru_if.read_resp_ready = !read_resp_ack_q;
            if (ci_ru_if.read_resp_ready & ci_ru_if.read_resp_valid) begin
                read_resp_ack_n = 1'b1;
                read_resp_n = ci_ru_if.read_resp.resp;
            end
            // Wait for Write Response
            ci_wu_if.write_resp_ready = !write_resp_ack_q;
            if (ci_wu_if.write_resp_ready & ci_wu_if.write_resp_valid) begin
                write_resp_ack_n = 1'b1;
                write_resp_n = ci_wu_if.write_resp.fail;
            end
        end
        DONE: begin
            instr_if.resp_valid = 1'b1;
            instr_if.resp_info.resp_type = 2'b10;
            instr_if.resp_info.error = read_resp_q[1] | write_resp_q;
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
            if (read_req_ack_n & write_req_ack_n) state_n = RESP;
        end
        RESP: begin
            if (read_resp_ack_n & write_resp_ack_n) state_n = DONE;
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
            read_resp_q <= '0;
            write_resp_q <= '0; 
            read_req_ack_q <= 1'b0;
            write_req_ack_q <= 1'b0;
            read_resp_ack_q <= 1'b0;
            write_resp_ack_q <= 1'b0;
        end
        else begin
            state_q <= state_n;
            instr_q <= instr_n;
            read_resp_q <= read_resp_n;
            write_resp_q <= write_resp_n;
            read_req_ack_q <= read_req_ack_n;
            write_req_ack_q <= write_req_ack_n;
            read_resp_ack_q <= read_resp_ack_n;
            write_resp_ack_q <= write_resp_ack_n;
        end
    end  

endmodule