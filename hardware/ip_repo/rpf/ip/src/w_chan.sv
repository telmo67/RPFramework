module w_chan #(
    // Write Data struct type
    parameter type mi_write_data_t = logic,
    // AXI W channel struct type
    parameter type mi_w_chan_t = logic
) (
    input logic      clk_i,
    input logic      rst_ni,
    // Input - Write Data
    output logic            write_data_ready_o,
    input  logic            write_data_valid_i,
    input  mi_write_data_t     write_data_i,
    // Output Channel - AXI W channel
    input   logic           mst_w_ready_i,
    output  logic           mst_w_valid_o,
    output  mi_w_chan_t        mst_w_chan_o
);

  typedef enum logic [1:0] {
    IDLE,
    W_PHASE,
    W_PHASE_END
  } state_t;

  state_t state_n, state_q;
  mi_w_chan_t w_chan_n, w_chan_q;
  logic [3:0] index_n, index_q;
  logic valid_n, valid_q;
  mi_write_data_t write_data_q, write_data_n;

  // stage logic
  always_comb begin
    // Default Values
    write_data_ready_o  = 1'b0;

    mst_w_valid_o = valid_q;
    mst_w_chan_o  = w_chan_q;
    w_chan_n      = w_chan_q;

    valid_n = valid_q;
    index_n = index_q;
    write_data_n = write_data_q;

    unique case (state_q)
      IDLE: begin
        write_data_ready_o = 1'b1;
        w_chan_n  = '0;
        index_n   = '0;
        valid_n = 1'b0;
        write_data_n = write_data_i;
      end
      W_PHASE: begin
        if(mst_w_ready_i)
          index_n = index_q + 1;

        w_chan_n.data = write_data_q.data[index_q*128 +: 128];
        w_chan_n.strb = write_data_q.strb[index_q*16 +: 16];
        w_chan_n.last = (index_q == write_data_q.len);

        w_chan_n.user = '0; 

        valid_n = 1'b1;
      end
      W_PHASE_END: begin
        w_chan_n  = '0;
        index_n   = '0;
        valid_n = 1'b0;
      end
      default: ;
    endcase
  end

  // Next stage logic
  always_comb begin
    state_n = state_q;

    unique case (state_q)
      IDLE: begin
        if (write_data_valid_i) state_n = W_PHASE;
      end
      W_PHASE: begin
        if (index_q == write_data_q.len) state_n = W_PHASE_END;
      end
      W_PHASE_END: begin
        if (mst_w_ready_i) state_n = IDLE;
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
      w_chan_q     <= '0;
      index_q      <= '0;
      valid_q      <= '0;
      write_data_q <= '0;
    end else begin
      state_q      <= state_n;
      w_chan_q     <= w_chan_n;
      index_q      <= index_n;
      valid_q      <= valid_n;
      write_data_q <= write_data_n;
    end
  end

endmodule
