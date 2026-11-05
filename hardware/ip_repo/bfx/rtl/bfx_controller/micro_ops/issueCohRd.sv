module issueCohRd #(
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

    import isa_pkg::rd_type_t;

    typedef enum logic [1:0] {
        IDLE,
        REQ,
        RESP,
        DONE
    } state_t;

    state_t state_q, state_n;

    instr_t instr_q, instr_n;
    
    data_transfer_t data_q, data_n; 

    logic [7:0] effective_bytes;
    logic [1023:0] shifted;

    assign state_o = state_q;

    // State Logic
    always_comb begin
        // Default values
        instr_n = instr_q;
        data_n = data_q;
        effective_bytes = '0;

        instr_if.req_ready = 1'b0;
        instr_if.resp_valid = 1'b0;
        shifted = '0;
        instr_if.resp_info.resp_type = 2'b00;
        instr_if.resp_info.data = '0;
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
            ci_ru_if.read_req.arcache = 4'b1111; // Doubt this would work for ReadNoSnoop
            ci_ru_if.read_req.if_id = bfx_ci_pkg::BFX_CONTROLLER_ID;
            // Calculate Aligned Address
            ci_ru_if.read_req.araddr = instr_q.addr[ACE_ADDR_SIZE-1:0] & ~(BUS_WIDTH-1);
            // Calculate Effective Required Bytes
            effective_bytes = (1 << instr_q.size) + instr_q.addr[BUS_WIDTH_LOG2-1:0];
            // Compute Size and Len for the Transaction
            ci_ru_if.read_req.arsize = (instr_q.size > BUS_WIDTH_LOG2) ? BUS_WIDTH_LOG2 : instr_q.size;
            ci_ru_if.read_req.arlen  = ((effective_bytes + (BUS_WIDTH - 1)) >> BUS_WIDTH_LOG2) - 1;
            // Descriminate between Read Snoop Types
            unique case (instr_q.i_type)
                isa_pkg::ReadNoSnoop: begin
                    ci_ru_if.read_req.arsnoop = 4'b0000;
                    ci_ru_if.read_req.ardomain = 2'b00;
                end
                isa_pkg::ReadOnce: begin
                    ci_ru_if.read_req.arsnoop = 4'b0000;
                    ci_ru_if.read_req.ardomain = 2'b10;
                end
                isa_pkg::ReadShared: begin   
                    ci_ru_if.read_req.arsnoop = 4'b0001;
                    ci_ru_if.read_req.ardomain = 2'b10;
                end
                isa_pkg::ReadClean: begin    
                    ci_ru_if.read_req.arsnoop = 4'b0010;
                    ci_ru_if.read_req.ardomain = 2'b10;
                end
                isa_pkg::ReadNotSharedDirty: begin
                    ci_ru_if.read_req.arsnoop = 4'b0011;
                    ci_ru_if.read_req.ardomain = 2'b10;
                end
                isa_pkg::ReadUnique: begin
                    ci_ru_if.read_req.arsnoop = 4'b0111;
                    ci_ru_if.read_req.ardomain = 2'b10;
                end 
                default: begin
                    ci_ru_if.read_req.arsnoop = 4'b0000;
                    ci_ru_if.read_req.ardomain = 2'b00;
                end
            endcase
        end
        RESP: begin
            // Wait for Response
            ci_ru_if.read_resp_ready = 1'b1;
            data_n = ci_ru_if.read_resp.data;
        end
        DONE: begin
            instr_if.resp_valid = 1'b1;
            instr_if.resp_info.resp_type = 2'b01;
            // Shift Data to Remove Offset
            instr_if.resp_info.data = data_q >> (instr_q.addr[BUS_WIDTH_LOG2-1:0] * 8);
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
            data_q  <= '0;
        end
        else begin
            state_q <= state_n;
            instr_q <= instr_n;
            data_q  <= data_n;
        end
    end  
    
endmodule