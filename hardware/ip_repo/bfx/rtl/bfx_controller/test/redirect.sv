module redirect # (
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
    parameter type snp_req_t = logic, 
    parameter type snp_resp_t = logic, 
    parameter type rf_r_regs_t = logic, 
    parameter type rf_w_regs_t = logic, 
    parameter type acaddr_t = logic,
    parameter type addr_t = logic,
    parameter type cache_line_t = logic
) (
    input  logic             clk_i,
    input  logic             rst_ni,

    input logic              trigger_i,

    output logic            snp_req_ready_o,
    input  snp_req_t        snp_req_i,

    input  logic            snp_resp_ready_i,
    output logic            snp_resp_valid_o,
    output snp_resp_t       snp_resp_o,

    bfx_mi_ru_if.master     mi_ru_if,

    logic [2:0]             state_o
);

    typedef enum logic [2:0] {
        IDLE,
        READ_REQ,
        READ_RESP,
        REDIRECT,
        READY,
        DUMMY
    } state_t;

    state_t state_q, state_n;

    addr_t addr_q, addr_n;
    cache_line_t data_q, data_n; 


    assign state_o = state_q;

    // State Logic
    always_comb begin
        // Default Values
        addr_n = addr_q;
        data_n = data_q;
        // Snoop Requests
        snp_req_ready_o = 1'b0;
        snp_resp_valid_o = 1'b0;
        snp_resp_o.crresp = 0;
        snp_resp_o.cache_line = '0;
        // Read No-Snoop
        mi_ru_if.read_req_valid = 1'b0;
        mi_ru_if.read_req.addr = '0;
        mi_ru_if.read_resp_ready = 1'b0;
        
        unique case(state_q) 
        IDLE: begin
            snp_req_ready_o = 1'b1;
            addr_n = snp_req_i.acaddr[39:0];
        end
        READ_REQ: begin
            mi_ru_if.read_req_valid = 1'b1;
            mi_ru_if.read_req.addr = addr_q;
        end
        READ_RESP: begin
            mi_ru_if.read_resp_ready = 1'b1;
            data_n = mi_ru_if.read_resp.cache_line;
        end
        REDIRECT: begin
            snp_resp_valid_o = 1'b1;
            snp_resp_o.crresp = 1;
            snp_resp_o.cache_line = data_q;
        end
        READY: begin
            addr_n = '0;
            data_n = '0;
        end
        DUMMY: begin
            snp_resp_valid_o = 1'b1;
            snp_resp_o.crresp = 0;
        end
        default: begin
            snp_resp_valid_o = 1'b0;
            snp_req_ready_o = 1'b0;
            snp_resp_o.crresp = 0;
            mi_ru_if.read_resp_ready = 1'b0;
            mi_ru_if.read_req_valid = 1'b0;
            addr_n = addr_q;
            data_n = data_q;
        end
        endcase
    end 

    // State Transition Logic
    always_comb begin

        state_n = state_q;

        unique case(state_q)
        IDLE: begin
            if (trigger_i) state_n = DUMMY;
        end
        READ_REQ: begin
            if (mi_ru_if.read_req_valid && mi_ru_if.read_req_ready) state_n = READ_RESP;
        end
        READ_RESP: begin
            if (mi_ru_if.read_resp_valid && mi_ru_if.read_resp_ready) state_n = REDIRECT;
        end
        REDIRECT: begin
            if (snp_resp_ready_i && snp_resp_valid_o) state_n = READY;
        end
        READY: begin
            state_n = IDLE;
        end
        DUMMY: begin
            if (snp_resp_ready_i && snp_resp_valid_o) state_n = READY;
        end
        default: begin
            state_n = state_q;
        end

        endcase
    end

    // State Machine Logic
    always_ff @(posedge clk_i or negedge rst_ni) begin
        if (!rst_ni) begin
            state_q <= IDLE;
            addr_q <= '0;
            data_q <= '0;
        end
        else begin
            state_q <= state_n;
            addr_q <= addr_n;
            data_q <= data_n;
        end
    end 

endmodule