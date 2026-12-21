module aw_chan #(
    // Write Request struct type
    parameter type mi_write_req_t = logic,
    // AXI AW channel struct type
    parameter type mi_aw_chan_t = logic
) (
    input logic clk_i,
    input logic rst_ni,
    // Input - Write Request
    output logic            write_req_ready_o,
    input  logic            write_req_valid_i,
    input  mi_write_req_t      write_req_i,
    // Output Channel - AXI AW channel
    input   logic           mst_aw_ready_i,
    output  logic           mst_aw_valid_o,
    output  mi_aw_chan_t       mst_aw_chan_o
);

  typedef enum logic [1:0] {
    IDLE,
    SEND_AW
  } state_t;

  state_t state_n, state_q;
  mi_aw_chan_t aw_ch_n, aw_ch_q;

  // stage logic
  always_comb begin
    // Default Values
    mst_aw_chan_o     = '0;
    mst_aw_valid_o    = 1'b0;
    write_req_ready_o  = 1'b0;

    aw_ch_n      = aw_ch_q;

    unique case (state_q)
      IDLE: begin
        write_req_ready_o     = 1'b1;

        aw_ch_n.id      = '0;  
        aw_ch_n.addr    = write_req_i.addr;   
        aw_ch_n.len     = write_req_i.len;  
        aw_ch_n.size    = write_req_i.size;   
        aw_ch_n.burst   = axi_pkg::BURST_INCR;    
        aw_ch_n.lock    = '0;    
        aw_ch_n.cache   = 4'b1111; // Write-back Write-allocate, Refer to page 65 of manual.     
        aw_ch_n.prot    = write_req_i.prot; // [2] Instruction access, [1] Non-secure access, [0] Privileged     
        aw_ch_n.qos     = '0;  
        aw_ch_n.region  = '0;      
        aw_ch_n.atop    = '0;    
        aw_ch_n.user    = '0;    
      end
      SEND_AW: begin
        mst_aw_chan_o   = aw_ch_q;
        mst_aw_valid_o  = 1'b1;
      end
      default: ;
    endcase
  end

  // Next stage logic
  always_comb begin
    state_n = state_q;

    unique case (state_q)
      IDLE: begin
        if (write_req_valid_i) state_n = SEND_AW;
      end
      SEND_AW: begin
        if (mst_aw_ready_i) state_n = IDLE;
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
      aw_ch_q      <= '0;
    end else begin
      state_q           <= state_n;
      aw_ch_q      <= aw_ch_n;
    end
  end

endmodule
