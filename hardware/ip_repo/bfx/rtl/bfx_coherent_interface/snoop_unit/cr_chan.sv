module cr_chan #(
    parameter type ci_cr_resp_t = logic,
    parameter type ci_cr_chan_t = logic
) (
    input logic clk_i,
    input logic rst_ni,
    // Input - CR resp
    output logic            cr_resp_ready_o,
    input  logic            cr_resp_valid_i,
    input  ci_cr_resp_t     cr_resp_i,
    // Output Channel - AXI CR channel
    input  logic            mst_cr_ready_i,
    output logic            mst_cr_valid_o,
    output ci_cr_chan_t     mst_cr_chan_o,

    // debug signals
    output logic [1:0]      state_o
);

    typedef enum logic [1:0] {
        IDLE,
        SEND_CR
    } state_t;

    state_t state_n, state_q;
    ci_cr_chan_t cr_ch_n, cr_ch_q;

    assign state_o = state_q;

    // stage logic
    always_comb begin
        // Default Values
        cr_resp_ready_o = '0;
        mst_cr_valid_o  = '0;

        mst_cr_chan_o   = '0;
        
        cr_ch_n         = cr_ch_q;

        unique case (state_q)
        IDLE: begin
            cr_resp_ready_o     = 1'b1;

            cr_ch_n.crresp = cr_resp_i.crresp;  
        end
        SEND_CR: begin
            mst_cr_chan_o   = cr_ch_q;
            mst_cr_valid_o  = 1'b1;
        end
        default: ;
        endcase
    end

    // Next stage logic
    always_comb begin
        state_n = state_q;

        unique case (state_q)
        IDLE: begin
            if (cr_resp_valid_i) state_n = SEND_CR;
            else state_n = state_q;
        end
        SEND_CR: begin
            if (mst_cr_ready_i) state_n = IDLE;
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
        state_q <= IDLE;
        cr_ch_q <= '0;
        end else begin
        state_q <= state_n;
        cr_ch_q <= cr_ch_n;
        end
    end

endmodule
