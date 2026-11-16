module r_chan #(
    // AXI R channel struct type
    parameter type mi_r_chan_t   = logic, 
    // Read Response struct type
    parameter type mi_read_resp_t = logic
) (
    input logic         clk_i,
    input logic         rst_ni,
    // Input Channel - AXI R Channel  
    output logic        slv_r_ready_o,
    input  logic        slv_r_valid_i,
    input  mi_r_chan_t     slv_r_chan_i,
    // Output Channel - Read Response (Including Data)
    input  logic        read_resp_ready_i,
    output logic        read_resp_valid_o,
    output mi_read_resp_t  read_resp_o
);

  typedef enum logic [1:0] {
    IDLE,
    R_PHASE,
    R_PHASE_END
  } state_t;

  state_t state_n, state_q;
  mi_read_resp_t read_resp_n, read_resp_q;
  logic [2:0] index_n, index_q;

  // stage logic
  always_comb begin
    // Default Values
    slv_r_ready_o     = 1'b0;
    read_resp_valid_o = 1'b0;
    
    read_resp_o = read_resp_q;
    read_resp_n = read_resp_q;

    index_n = index_q;

    unique case (state_q)
        IDLE: begin
          read_resp_n = '0; 
          index_n     = '0;
        end
        R_PHASE: begin
          if(slv_r_valid_i) begin
            index_n = index_q + 1;
            read_resp_n.data[index_q*128 +: 128] = slv_r_chan_i.data;
          end
          slv_r_ready_o = 1'b1;
        end
        R_PHASE_END: begin
            read_resp_valid_o = 1'b1;
        end
        default: ;
    endcase
  end

  // Next stage logic
  always_comb begin
    state_n = state_q;

    unique case (state_q)
        IDLE: begin
          if (slv_r_valid_i) state_n = R_PHASE;
        end
        R_PHASE: begin
          if (slv_r_chan_i.last) state_n = R_PHASE_END;
        end
        R_PHASE_END: begin
          if (read_resp_ready_i) state_n = IDLE;
        end
        default: begin
            state_n = IDLE;
        end
    endcase
  end

  // Sequential process
  always_ff @(posedge clk_i or negedge rst_ni) begin
    if (!rst_ni) begin
      state_q     <= IDLE;
      read_resp_q <= '0;
      index_q     <= '0;
    end else begin
      state_q     <= state_n;
      read_resp_q <= read_resp_n;
      index_q     <= index_n;
    end
  end

endmodule
