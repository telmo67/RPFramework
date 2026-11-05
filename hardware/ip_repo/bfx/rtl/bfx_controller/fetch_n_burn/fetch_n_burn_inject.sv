
module fetch_n_burn_inject #(
    parameter type data_t = logic,
    parameter type addr_t = logic,
    parameter type mvc_inj_t = logic
) (
    input  logic        clk_i,
    input  logic        rst_ni,
    
    // Input - Inject Request
    output logic          req_ready_o,
    input  logic          req_valid_i,
    input  mvc_inj_t      req_i,

    // Output - CL ADDR 
    input   logic       cl_addr_ready_i,
    output  logic       cl_addr_valid_o,
    output  addr_t      cl_addr_o,
    // Input - CL
    output  logic       cl_ready_o,
    input   logic       cl_valid_i,
    input   data_t      cl_i,

    // Output - Read Request
    input   logic       snoop_rsp_ready_i,
    output  logic       snoop_rsp_valid_o,
    output  data_t      snoop_rsp_o,

    // Sideband Signals
    input  logic        cache_hit_i
);

  typedef enum logic [2:0] {
    IDLE,
    READ_CL,
    RCV_CL,
    INJECT,
    REJECT_REQ
  } state_t;

  state_t state_n, state_q;
  data_t snoop_rsp_n, snoop_rsp_q;
  addr_t cl_addr_n, cl_addr_q;

  // stage logic
  always_comb begin
    // Default Values
    req_ready_o         = 0;
    cl_ready_o          = 0;
    cl_addr_valid_o     = 0;
    snoop_rsp_valid_o   = 0;

    cl_addr_n = cl_addr_q;
    cl_addr_o = cl_addr_q; 

    snoop_rsp_n = snoop_rsp_q;
    snoop_rsp_o = snoop_rsp_q;

    unique case (state_q)
        IDLE: begin
          cl_addr_n = req_i.addr;
        end
        READ_CL: begin
          cl_addr_valid_o = 1;
        end
        RCV_CL: begin
          cl_ready_o = 1;
          snoop_rsp_n = cl_i;
        end
        INJECT: begin
          // Just ready to process the request after we know if the CL is in cahe or not
          req_ready_o = 1;
          snoop_rsp_valid_o = 1;
        end
        REJECT_REQ: begin
          // Just ready to process the request after we know if the CL is in cahe or not
          req_ready_o = 1;
        end
        default: ;
    endcase
  end

  // Next stage logic
  always_comb begin
    state_n = state_q;

    unique case (state_q)
      IDLE: begin
        if (req_valid_i) state_n = READ_CL;
        else state_n = state_q;
      end
      READ_CL: begin
        if (cl_addr_ready_i) state_n = RCV_CL;
        else state_n = state_q;
      end
      RCV_CL: begin
        if(cl_valid_i && cache_hit_i) state_n = INJECT;
        else if(cl_valid_i && !cache_hit_i) state_n = REJECT_REQ;
        else state_n = state_q;
      end
      INJECT: begin
        if(snoop_rsp_ready_i) state_n = IDLE;
        else state_n = state_q;
      end
      REJECT_REQ: begin
        state_n = IDLE;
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
        snoop_rsp_q <= '0;
        cl_addr_q   <= '0;
    end else begin
        state_q     <= state_n;
        snoop_rsp_q <= snoop_rsp_n;
        cl_addr_q   <= cl_addr_n;
    end
  end

endmodule
