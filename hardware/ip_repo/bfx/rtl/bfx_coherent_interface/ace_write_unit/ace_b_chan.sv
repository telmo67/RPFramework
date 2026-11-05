module ace_b_chan #(
    parameter type ci_write_resp_t = logic,
    parameter type ci_b_chan_t = logic
) (
    input logic clk_i,
    input logic rst_ni,
    // Input Channel - AXI B channel
    output  logic           slv_b_ready_o,
    input   logic           slv_b_valid_i,
    output  logic           slv_wack_o,
    input   ci_b_chan_t     slv_b_chan_i,
    // Output - Write Response
    input   logic           write_resp_ready_i,
    output  logic           write_resp_valid_o,
    output  ci_write_resp_t write_resp_o,
    // debug signals
    output logic [1:0]      state_o      
);

    typedef enum logic [1:0] {
        IDLE,
        OKAY,
        ERROR, 
        SEND
    } state_t;

    state_t state_n, state_q;
    ci_write_resp_t write_resp_n, write_resp_q;

    assign state_o = state_q;

    // stage logic
    always_comb begin
        // Default Values
        slv_b_ready_o       = 1'b0;
        write_resp_valid_o  = 1'b0;
        slv_wack_o          = 1'b0;

        write_resp_o = write_resp_q;
        write_resp_n = write_resp_q;

        unique case (state_q)
        IDLE: begin
            slv_b_ready_o = 1'b1;
        end
        OKAY: begin
            write_resp_n.error = slv_b_chan_i.bresp;
            write_resp_n.fail  = 1'b0;
            slv_wack_o         = 1'b1;
        end
        ERROR: begin
            write_resp_n.error = slv_b_chan_i.bresp;
            write_resp_n.fail  = 1'b1;
            slv_wack_o         = 1'b1;
        end
        SEND: begin 
            write_resp_valid_o = 1'b1;
        end
        default: ;
        endcase
    end

    // Next stage logic
    always_comb begin
        state_n = state_q;

        unique case (state_q)
        IDLE: begin
            if (slv_b_valid_i) begin
                if((slv_b_chan_i.bresp == axi_pkg::RESP_SLVERR || 
                    slv_b_chan_i.bresp == axi_pkg::RESP_DECERR))
                    state_n = ERROR;
                else 
                    state_n = OKAY;
            end
        end
        OKAY: begin
            state_n = SEND;
        end
        ERROR: begin
            state_n = SEND;
        end
        SEND: begin
            if (write_resp_ready_i) state_n = IDLE;
        end
        default: begin
            state_n = IDLE;
        end
        endcase
    end

    // Sequential process
    always_ff @(posedge clk_i or negedge rst_ni) begin
        if (!rst_ni) begin
            state_q      <= IDLE;
            write_resp_q <= '0;
        end else begin
            state_q      <= state_n;
            write_resp_q <= write_resp_n;
        end
    end

endmodule
