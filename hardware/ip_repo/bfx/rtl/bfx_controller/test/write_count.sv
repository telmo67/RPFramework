module write_count # (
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

    bfx_ci_wu_if.master      ci_wu_if,

    logic [2:0]             state_o
);

    typedef enum logic [2:0] {
        IDLE,
        INCR,
        WRITE_REQ,
        WRITE_DATA,
        WRITE_RESP
    } state_t;

    state_t state_q, state_n;

    logic [511:0] counter_d, counter_n;

    assign state_o = state_q;

    // State Logic
    always_comb begin
        // Default Values
        counter_n = counter_d;
        // Write No-Snoop
        ci_wu_if.write_req_valid = 1'b0;
        ci_wu_if.write_req.awaddr = 44'h00040000000;
        ci_wu_if.write_req.awsnoop = 3'b001;
        ci_wu_if.write_req.awdomain = 2'b10;
        ci_wu_if.write_data_valid = 1'b0;   
        ci_wu_if.write_data.cache_line = {counter_d[128*4-1:128*3], 
                                          counter_d[128*3-1:128*2], 
                                          counter_d[128*2-1:128*1], 
                                          counter_d[128*1-1:128*0]};
        ci_wu_if.write_resp_ready = 1'b0;

        unique case(state_q) 
        IDLE: begin

        end
        INCR: begin
            counter_n = counter_d + 1;
        end
        WRITE_REQ: begin
            ci_wu_if.write_req_valid = 1'b1;
        end
        WRITE_DATA: begin
            ci_wu_if.write_data_valid = 1'b1;
        end
        WRITE_RESP: begin
            ci_wu_if.write_resp_ready = 1'b1;
        end
        default: begin
            ci_wu_if.write_resp_ready = 1'b0;
            ci_wu_if.write_req_valid = 1'b0;
            ci_wu_if.write_data_valid = 1'b0;
            counter_n = counter_d;
        end
        endcase
    end 

    // State Transition Logic
    always_comb begin

        state_n = state_q;

        unique case(state_q)
        IDLE: begin
            if (trigger_i) state_n = INCR;
        end
        INCR: begin
            state_n = WRITE_REQ;
        end
        WRITE_REQ: begin
            if (ci_wu_if.write_req_ready && ci_wu_if.write_req_valid) state_n = WRITE_DATA;
        end
        WRITE_DATA: begin
            if (ci_wu_if.write_data_ready && ci_wu_if.write_data_valid) state_n = WRITE_RESP;
        end
        WRITE_RESP: begin
            if (ci_wu_if.write_resp_ready && ci_wu_if.write_resp_valid) state_n = IDLE;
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
            counter_d <= 0;
        end
        else begin
            state_q <= state_n;
            counter_d <= counter_n;
        end
    end

endmodule