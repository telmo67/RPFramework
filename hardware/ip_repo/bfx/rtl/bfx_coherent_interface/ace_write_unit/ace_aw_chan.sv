module ace_aw_chan #(
    parameter type ci_write_req_t = logic,
    parameter type ci_aw_chan_t = logic
) (
    input logic clk_i,
    input logic rst_ni,
    // Input - Write Request
    output logic            write_req_ready_o,
    input  logic            write_req_valid_i,
    input  ci_write_req_t   write_req_i,
    // Output Channel - AXI AW channel
    input   logic           mst_aw_ready_i,
    output  logic           mst_aw_valid_o,
    output  ci_aw_chan_t    mst_aw_chan_o,

    // debug signals
    output logic [1:0]      state_o
);

  typedef enum logic [1:0] {
    IDLE,
    SEND_AW
  } state_t;

  state_t state_n, state_q;
  ci_aw_chan_t aw_ch_n, aw_ch_q;

  assign state_o = state_q;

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

        aw_ch_n.awid      = write_req_i.awid;  
        aw_ch_n.awaddr    = write_req_i.awaddr;   
        aw_ch_n.awlen     = write_req_i.awlen;   // 4 bursts of 16B (128 bits) to match 64B cache line size  
        aw_ch_n.awsize    = write_req_i.awsize; //Size of each burst is 16B (data-bus of 128 bits )    
        aw_ch_n.awburst   = axi_pkg::BURST_INCR;    
        aw_ch_n.awlock    = '0;    
        aw_ch_n.awcache   = write_req_i.awcache; // Write-back Write-allocate, Refer to page 65 of manual.     
        aw_ch_n.awprot    = write_req_i.awprot;
        aw_ch_n.awqos     = '0;  
        aw_ch_n.awregion  = '0;      
        aw_ch_n.awuser    = '0;    
        aw_ch_n.awbar     = write_req_i.awbar;
        aw_ch_n.awdomain  = write_req_i.awdomain;    
        aw_ch_n.awsnoop   = write_req_i.awsnoop;  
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
      state_q <= IDLE;
      aw_ch_q <= '0;
    end else begin
      state_q <= state_n;
      aw_ch_q <= aw_ch_n;
    end
  end

endmodule
