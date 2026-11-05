
module fetch_n_burn_burn #(
    // BFX Monitor Vetted Code struct type
    parameter type data_t = logic,
    parameter type acaddr_t = logic,
    parameter type mvc_brn_t = logic,
    parameter type mi_read_req_t = logic,
    parameter type mi_read_resp_t = logic,
    parameter type ci_read_req_t = logic,
    parameter type ci_read_resp_t = logic
) (
    input logic                     clk_i,
    input logic                     rst_ni,
    // Input Channel - burn Request
    output logic                    req_ready_o,
    input  logic                    req_valid_i,
    input  mvc_brn_t                req_i,

    // Output - Snoop Request
    input  logic                    brn_req_ready_i,
    output logic                    brn_req_valid_o,
    output ci_read_req_t            brn_req_o,
    // Input - Snoop Response 
    output logic                    brn_resp_ready_o,
    input  logic                    brn_resp_valid_i,
    input  ci_read_resp_t           brn_resp_i
);

typedef enum logic [2:0] {
    IDLE,
    BURN_CL,
    BURN_CL_COMPLETION
  } state_t;

  state_t state_n, state_q;
  acaddr_t invl_cl_n, invl_cl_q;

  // stage logic
  always_comb begin
    // Default Values
    req_ready_o             = 0;
    brn_req_valid_o         = 0;
    brn_resp_ready_o        = 0;

    brn_req_o = '0;

    invl_cl_n = invl_cl_q;


    unique case (state_q)
        IDLE: begin
            // if outstanding request, wait -> req_ready_o = 0;
            req_ready_o = 1;
            brn_resp_ready_o = 1;
            invl_cl_n = req_i.acaddr;
        end
        BURN_CL: begin
            brn_req_o.arid     = '0;
            brn_req_o.araddr   = invl_cl_q;
            brn_req_o.arlen    = 8'h3;   // 4 bursts of 16B (128 bits) to match 64B cache line size
            brn_req_o.arsize   = 3'b100; //Size of each burst is 16B    
            brn_req_o.arburst  = axi_pkg::BURST_WRAP; 
            brn_req_o.arlock   = '0;  
            brn_req_o.arcache  = 4'h3; // Read-Allocate, refer to page 64 of manual.  
            brn_req_o.arprot   = 3'b011; // [2] Instruction access, [1] Non-secure access, [0] Privileged   
            brn_req_o.arqos    = '0; 
            brn_req_o.arregion = '0;      
            brn_req_o.aruser   = '0;   
            brn_req_o.arbar    = '0;
            brn_req_o.ardomain = 2'b10; // Outer Shareable
            brn_req_o.arsnoop  = ace_pkg::MAKEINVALIDE;

            brn_req_valid_o = 1;
            // set outstanding request
        end
        BURN_CL_COMPLETION: begin
            // clean outstanding request
        end
        default: ;
    endcase
  end

  // Next stage logic
  always_comb begin
    state_n = state_q;

    unique case (state_q)
      IDLE: begin
        if (req_valid_i) state_n = BURN_CL;
        else if (brn_resp_valid_i) state_n = BURN_CL_COMPLETION;
        else state_n = state_q;
      end
      BURN_CL: begin
        if (brn_req_ready_i) state_n = IDLE;
        else state_n = state_q;
      end
      BURN_CL_COMPLETION: begin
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
        invl_cl_q   <= '0;
    end else begin
        state_q     <= state_n;
        invl_cl_q   <= invl_cl_n;
    end
  end

endmodule
