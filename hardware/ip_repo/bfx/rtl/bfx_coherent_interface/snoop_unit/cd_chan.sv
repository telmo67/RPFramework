module cd_chan #(
    parameter type ci_cd_resp_t = logic,
    parameter type ci_cd_chan_t = logic
) (
    input logic      clk_i,
    input logic      rst_ni,
    // Input - CD Resp
    output logic            cd_resp_ready_o,
    input  logic            cd_resp_valid_i,
    input  ci_cd_resp_t     cd_resp_i,
    // Output Channel - AXI CD channel
    input  logic            mst_cd_ready_i,
    output logic            mst_cd_valid_o,
    output ci_cd_chan_t     mst_cd_chan_o,

    // debug signals
    output logic [1:0]      state_o
);

  typedef enum logic [1:0] {
    IDLE,
    CD_W_PHASE
  } state_t;

  state_t state_n, state_q;
  ci_cd_resp_t cd_resp_n, cd_resp_q;
  logic [1:0] index_n, index_q;

  assign state_o = state_q;

  // stage logic
  always_comb begin
    // Default Values
    cd_resp_ready_o  = 1'b0;
    mst_cd_valid_o   = 1'b0;

    mst_cd_chan_o = '0;

    cd_resp_n = cd_resp_q;

    index_n = index_q;

    unique case (state_q)
      IDLE: begin
        cd_resp_ready_o = 1'b1;
        index_n         = '0;
        cd_resp_n       = cd_resp_i;
      end
      CD_W_PHASE: begin
        if(mst_cd_ready_i)
          index_n = index_q + 1;

        mst_cd_chan_o.cddata =  (index_q == 1) ? cd_resp_q.cache_line[127+128*1:0+128*1]: 
                                (index_q == 2) ? cd_resp_q.cache_line[127+128*2:0+128*2]: 
                                (index_q == 3) ? cd_resp_q.cache_line[127+128*3:0+128*3]: 
                                                 cd_resp_q.cache_line[127+128*0:0+128*0]; 

        mst_cd_chan_o.cdlast  = (index_q == 3) ? 1'b1 : 1'b0; 
        mst_cd_valid_o        = 1'b1;
      end
      default: ;
    endcase
  end

  // Next stage logic
  always_comb begin
    state_n = state_q;

    unique case (state_q)
      IDLE: begin
        if (cd_resp_valid_i) state_n = CD_W_PHASE;
        else state_n = state_q;
      end
      CD_W_PHASE: begin
        if (mst_cd_ready_i && (index_q == 3) ) state_n = IDLE;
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
      state_q   <= IDLE;
      cd_resp_q <= '0;
      index_q   <= '0;
    end else begin
      state_q   <= state_n;
      cd_resp_q <= cd_resp_n;
      index_q   <= index_n;
    end
  end

endmodule
