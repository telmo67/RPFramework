module ace_w_chan #(
    parameter type ci_write_data_t = logic,
    parameter type ci_w_chan_t = logic
) (
    input logic      clk_i,
    input logic      rst_ni,
    // Input - Write Data
    output logic            write_data_ready_o,
    input  logic            write_data_valid_i,
    input  ci_write_data_t  write_data_i,
    // Output Channel - AXI W channel
    input   logic           mst_w_ready_i,
    output  logic           mst_w_valid_o,
    output  ci_w_chan_t     mst_w_chan_o,

    // debug signals
    output logic [1:0]      state_o
);

  typedef enum logic [1:0] {
    IDLE,
    W_PHASE,
    W_PHASE_END
  } state_t;

  state_t state_n, state_q;
  ci_w_chan_t w_chan_n, w_chan_q;
  logic [3:0] index_n, index_q;
  logic valid_n, valid_q;
  ci_write_data_t write_data_q, write_data_n;

  assign state_o = state_q;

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

        w_chan_n.wdata = write_data_q.wdata[index_q*128 +: 128];
        w_chan_n.wstrb = write_data_q.wstrb[index_q*16 +: 16];
        w_chan_n.wlast = (index_q == write_data_q.wlen);

        w_chan_n.wuser = '0; 
        w_chan_n.wid   = w_chan_q.wid; 

        valid_n = 1'b1;
      end
      W_PHASE_END: begin // last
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
        if (index_q == write_data_q.wlen) state_n = W_PHASE_END;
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
      state_q   <= IDLE;
      w_chan_q  <= '0;
      index_q   <= '0;
      valid_q   <= '0;
      write_data_q <= '0;
    end else begin
      state_q   <= state_n;
      w_chan_q  <= w_chan_n;
      index_q   <= index_n;
      valid_q   <= valid_n;
      write_data_q <= write_data_n;
    end
  end

endmodule
