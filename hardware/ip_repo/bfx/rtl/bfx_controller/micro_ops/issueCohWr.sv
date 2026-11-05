module issueCohWr #(
    parameter type instr_t                = logic,
    parameter type resp_t                 = logic,
    parameter type resp_type_t            = logic,
    parameter type data_transfer_t        = logic,
    parameter type compl_t                = logic,
    parameter type len_t                  = logic,      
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

    import isa_pkg::wr_type_t;

 typedef enum logic [2:0] {
        IDLE,
        REQ,
        DATA,
        RESP,
        DONE
    } state_t;

    state_t state_q, state_n;

    instr_t instr_q, instr_n;
    data_transfer_t data_q, data_n;
    
    compl_t resp_q, resp_n; 
    len_t   len_q, len_n;  

    logic [7:0] effective_bytes, bytes;
    logic [127:0] mask;

    assign state_o = state_q;

    // State Logic
    always_comb begin
        // Default values
        instr_n = instr_q;
        data_n = data_q;
        resp_n = resp_q;
        len_n = len_q;
        effective_bytes = '0;
        bytes = '0;
        mask = '0;

        instr_if.req_ready = 1'b0;
        instr_if.resp_valid = 1'b0;
        instr_if.resp_info.resp_type = 2'b00;
        instr_if.resp_info.error = '0;
        ci_wu_if.write_req_valid = 1'b0;
        ci_wu_if.write_req = '0;
        ci_wu_if.write_data_valid = 1'b0;

        ci_wu_if.write_resp_ready = 1'b0;
        ci_wu_if.write_data = '0;
        unique case(state_q)
        IDLE: begin
            instr_if.req_ready = 1'b1;
            instr_n = instr_if.req_instr;
            data_n = instr_if.req_data;
        end
        REQ: begin
            ci_wu_if.write_req_valid = 1'b1;
            // Config Write Request
            ci_wu_if.write_req.awid = '0;
            ci_wu_if.write_req.awbar = 2'b00;
            ci_wu_if.write_req.awprot = instr_q.attr;
            ci_wu_if.write_req.awcache = 4'b1111; // Doubt this would work for WriteNoSnoop
            ci_wu_if.write_req.if_id = bfx_ci_pkg::BFX_CONTROLLER_ID;
            // Calculate Aligned Address
            ci_wu_if.write_req.awaddr = instr_q.addr[ACE_ADDR_SIZE-1:0] & ~(BUS_WIDTH-1);
            // Calculate Effective Required Bytes
            effective_bytes = (1 << instr_q.size) + instr_q.addr[BUS_WIDTH_LOG2-1:0];
            // Compute Size and Len for the Transaction
            len_n = ((effective_bytes + (BUS_WIDTH - 1)) >> BUS_WIDTH_LOG2) - 1;
            ci_wu_if.write_req.awsize = (instr_q.size > BUS_WIDTH_LOG2) ? BUS_WIDTH_LOG2 : instr_q.size;
            ci_wu_if.write_req.awlen  = len_n;
            unique case (instr_q.i_type) 
                isa_pkg::WriteNoSnoop: begin
                    ci_wu_if.write_req.awsnoop = 3'b000;
                    ci_wu_if.write_req.awdomain = 2'b00;
                end
                isa_pkg::WriteUnique: begin
                    ci_wu_if.write_req.awsnoop = 3'b000;
                    ci_wu_if.write_req.awdomain = 2'b10;
                end
                isa_pkg::WriteLineUnique: begin
                    ci_wu_if.write_req.awsnoop = 3'b001;
                    ci_wu_if.write_req.awdomain = 2'b10;   
                end
                isa_pkg::WriteClean: begin
                    ci_wu_if.write_req.awsnoop = 3'b010;
                    ci_wu_if.write_req.awdomain = 2'b10;
                end
                isa_pkg::WriteBack: begin
                    ci_wu_if.write_req.awsnoop = 3'b011;
                    ci_wu_if.write_req.awdomain = 2'b10;
                end
                default: begin
                    ci_wu_if.write_req.awsnoop = 3'b000;
                    ci_wu_if.write_req.awdomain = 2'b00;
                end
            endcase
        end
        DATA: begin
            ci_wu_if.write_data_valid = 1'b1;
            // Shift Data and Strobes to Account for Offset
            ci_wu_if.write_data.wdata = data_q << (instr_q.addr[BUS_WIDTH_LOG2-1:0] * 8);
            bytes = 1 << instr_q.size;
            mask = (bytes >= 128) ? {128{1'b1}} : {128{1'b1}} >> (128 - bytes); 
            ci_wu_if.write_data.wstrb = mask << instr_q.addr[BUS_WIDTH_LOG2-1:0];
            ci_wu_if.write_data.wlen  = len_q;
        end
        RESP: begin
            // Wait for Response
            ci_wu_if.write_resp_ready = 1'b1;
            resp_n = ci_wu_if.write_resp.fail;
        end
        DONE: begin
            instr_if.resp_valid = 1'b1;
            instr_if.resp_info.resp_type = 2'b10;
            // Provide error response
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
            if (ci_wu_if.write_req_ready) state_n = DATA;
        end
        DATA: begin
            if (ci_wu_if.write_data_ready) state_n = RESP;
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
            data_q  <= '0;
            resp_q  <= '0;
            len_q   <= '0;
        end
        else begin
            state_q <= state_n;
            instr_q <= instr_n;
            data_q  <= data_n;
            resp_q  <= resp_n;
            len_q   <= len_n;
        end
    end  
    
endmodule