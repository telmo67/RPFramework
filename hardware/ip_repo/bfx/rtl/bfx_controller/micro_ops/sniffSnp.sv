module sniffSnp #(
    parameter type instr_t  = logic,
    parameter type resp_t   = logic,
    parameter type snp_resp_t = logic
)  (
    // Global Signals
    input   logic           clk_i,
    input   logic           rst_ni,

    // Controller Interface
    bfx_instr_if.slave      instr_if,    

    // Snoop Monitor Interface
    bfx_snp_mon_if.master   snp_mon_if,
    
    // Debug Signals
    output  logic [1:0]     state_o
);

    import snp_monitor_pkg::monitor_op_t;

    typedef enum logic [1:0] {
        IDLE,
        REQ,
        RESP,
        DONE
    } state_t;

    state_t state_q, state_n;

    instr_t instr_q, instr_n;

    snp_resp_t resp_q, resp_n;

    assign state_o = state_q;

    // State Logic
    always_comb begin
        // Default values
        instr_n = instr_q;

        instr_if.req_ready = 1'b0;
        instr_if.resp_valid = 1'b0;
        instr_if.resp_info.resp_type = 2'b00;
        instr_if.resp_info.error = 1'b0;
        instr_if.resp_info.data = '0;
        instr_if.resp_info.id = '0;

        snp_mon_if.req_valid = 1'b0;
        snp_mon_if.req = '0;
        snp_mon_if.resp_ready = 1'b0;

        resp_n = resp_q;

        unique case(state_q)
        IDLE: begin
            instr_if.req_ready = 1'b1;
            instr_n = instr_if.req_instr;
        end
        REQ: begin
            snp_mon_if.req_valid = 1'b1;
            snp_mon_if.req.op = snp_monitor_pkg::ADD;
            snp_mon_if.req.addr = instr_q.addr;
            snp_mon_if.req.all_addr = instr_q.attr[1];
            snp_mon_if.req.s_type = instr_q.i_type;
            snp_mon_if.req.all_type = instr_q.attr[0];
            snp_mon_if.req.id = '0;
            snp_mon_if.req.size = instr_q.size;
            snp_mon_if.req.oneshot = instr_q.attr[2];
        end
        RESP: begin
            // Wait for Response
            snp_mon_if.resp_ready = 1'b1;
            resp_n = snp_mon_if.resp;
        end
        DONE: begin
            instr_if.resp_valid = 1'b1;
            instr_if.resp_info.resp_type = 2'b11;
            instr_if.resp_info.error = resp_q.error;
            instr_if.resp_info.id = resp_q.id;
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
            if (snp_mon_if.req_ready) state_n = RESP;
        end
        RESP: begin
            if (snp_mon_if.resp_valid) state_n = DONE;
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
            resp_q  <= '0;
        end
        else begin
            state_q <= state_n;
            instr_q <= instr_n;
            resp_q  <= resp_n;
        end
    end  

endmodule