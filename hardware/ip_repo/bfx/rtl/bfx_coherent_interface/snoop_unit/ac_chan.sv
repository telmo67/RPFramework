module ac_chan #(
    parameter type ci_ac_chan_t = logic,
    parameter type ci_ac_req_t = logic
) (
    input logic clk_i,
    input logic rst_ni,
    // Input Channel - AXI AC channel
    output logic            slv_ac_ready_o,
    input  logic            slv_ac_valid_i,
    input  ci_ac_chan_t     slv_ac_chan_i,
    // Output - AC Req
    input  logic            ac_req_ready_i,
    output logic            ac_req_valid_o,
    output ci_ac_req_t      ac_req_o,

    // debug signals
    output logic [1:0]      state_o
);

  typedef enum logic [1:0] {
      IDLE,
      SEND
  } state_t;

  state_t state_n, state_q;
  ci_ac_req_t ac_req_n, ac_req_q;

    assign state_o = state_q;

  // stage logic
  always_comb begin
      // Default Values
      slv_ac_ready_o  = 1'b0;
      ac_req_valid_o  = 1'b0;

      ac_req_o = ac_req_q;
      ac_req_n = ac_req_q;

      unique case (state_q)
      IDLE: begin
          slv_ac_ready_o = 1'b1;
          ac_req_n.acaddr   = slv_ac_chan_i.acaddr;
          ac_req_n.acsnoop  = slv_ac_chan_i.acsnoop;
      end
      SEND: begin 
          ac_req_valid_o = 1'b1;
      end
      default: ;
      endcase
  end

  // Next stage logic
  always_comb begin
      state_n = state_q;

      unique case (state_q)
      IDLE: begin
          if (slv_ac_valid_i) state_n = SEND;
          else state_n = state_q;
      end
      SEND: begin
          if (ac_req_ready_i) state_n = IDLE;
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
          state_q  <= IDLE;
          ac_req_q <= '0;
      end else begin
          state_q  <= state_n;
          ac_req_q <= ac_req_n;
      end
  end


endmodule
