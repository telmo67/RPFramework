module ar_chan #(
    // Read Request struct type
    parameter type mi_read_req_t = logic,
    // AXI AR channel struct type
    parameter type mi_ar_chan_t = logic
) (
    input logic clk_i,
    input logic rst_ni,
    // Input Channel - Read Request
    output logic        read_req_ready_o,
    input  logic        read_req_valid_i,
    input  mi_read_req_t   read_req_i,
    // Output Channel - AXI AR channel
    input  logic        mst_ar_ready_i,
    output logic        mst_ar_valid_o,
    output mi_ar_chan_t      mst_ar_chan_o
);

  typedef enum logic [1:0] {
    IDLE,
    SEND_AR
  } state_t;

  state_t state_n, state_q;
  mi_ar_chan_t ar_ch_n, ar_ch_q;

  // stage logic
  always_comb begin
    // Default Values
    mst_ar_chan_o     = '0;
    mst_ar_valid_o    = 1'b0;
    read_req_ready_o  = 1'b0;

    ar_ch_n      = ar_ch_q;

    unique case (state_q)
      IDLE: begin
        read_req_ready_o     = 1'b1;

        ar_ch_n.id      = '0;
        ar_ch_n.addr    = read_req_i.addr;  
        ar_ch_n.len     = read_req_i.len;
        ar_ch_n.size    = read_req_i.size; 
        ar_ch_n.burst   = axi_pkg::BURST_INCR;   
        ar_ch_n.lock    = '0;  
        ar_ch_n.cache   = 4'b1111; // Read-Allocate //Refer to page 64 of manual.  
        ar_ch_n.prot    = read_req_i.prot; // [2] Instruction access, [1] Non-secure access, [0] Privileged   
        ar_ch_n.qos     = '0; 
        ar_ch_n.region  = '0;      
        ar_ch_n.user    = '0;   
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
      state_q           <= IDLE;
      ar_ch_q      <= '0;
    end else begin
      state_q           <= state_n;
      ar_ch_q      <= ar_ch_n;
    end
  end

endmodule
