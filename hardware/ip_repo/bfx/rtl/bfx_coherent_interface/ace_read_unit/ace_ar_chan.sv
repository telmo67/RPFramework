
module ace_ar_chan #(
    parameter type ci_read_req_t = logic,
    parameter type ci_ar_chan_t = logic
) (
    input logic clk_i,
    input logic rst_ni,
    // Input Channel - Read Request
    output logic          read_req_ready_o,
    input  logic          read_req_valid_i,
    input  ci_read_req_t  read_req_i,
    // Output Channel - AXI AR channel
    input  logic          mst_ar_ready_i,
    output logic          mst_ar_valid_o,
    output ci_ar_chan_t   mst_ar_chan_o,

    // debug signals
    output logic [1:0]      state_o
);

  typedef enum logic [1:0] {
    IDLE,
    SEND_AR
  } state_t;

  state_t state_n, state_q;
  ci_ar_chan_t ar_ch_n, ar_ch_q;

  assign state_o = state_q;

  // stage logic
  always_comb begin
    // Default Values
    mst_ar_chan_o     = '0;
    mst_ar_valid_o    = 1'b0;
    read_req_ready_o  = 1'b0;

    ar_ch_n      = ar_ch_q;

    unique case (state_q)
      IDLE: begin
        read_req_ready_o = 1'b1;

        ar_ch_n.arid      = read_req_i.arid;
        ar_ch_n.araddr    = read_req_i.araddr;
        ar_ch_n.arlen     = read_req_i.arlen;
        ar_ch_n.arsize    = read_req_i.arsize;
        ar_ch_n.arburst   = axi_pkg::BURST_INCR;
        ar_ch_n.arlock    = '0;
        ar_ch_n.arcache   = read_req_i.arcache; // Read-Allocate //Refer to page 64 of manual.  
        ar_ch_n.arprot    = read_req_i.arprot; // [2] Instruction access, [1] Non-secure access, [0] Privileged  
        ar_ch_n.arqos     = '0;
        ar_ch_n.arregion  = '0;
        ar_ch_n.aruser    = '0;
        ar_ch_n.arbar     = read_req_i.arbar;
        ar_ch_n.ardomain  = read_req_i.ardomain;
        ar_ch_n.arsnoop   = read_req_i.arsnoop;
      end
      SEND_AR: begin
        mst_ar_chan_o   = ar_ch_q;
        mst_ar_valid_o  = 1'b1;
      end
      default: ;
    endcase
  end

  // Next stage logic
  always_comb begin
    state_n = state_q;

    unique case (state_q)
      IDLE: begin
        if (read_req_valid_i) state_n = SEND_AR;
      end
      SEND_AR: begin
        if (mst_ar_ready_i) state_n = IDLE;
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
      ar_ch_q   <= '0;
    end else begin
      state_q   <= state_n;
      ar_ch_q   <= ar_ch_n;
    end
  end

endmodule
