
module fetch_n_burn_controller #(
    parameter type mvc_req_t = logic, 
    parameter type mvc_pf_t = logic, 
    parameter type mvc_inj_t = logic, 
    parameter type mvc_brn_t = logic, 
    parameter type mi_read_req_t = logic,
    parameter type mi_read_resp_t = logic, 
    parameter type acaddr_t = logic,
    parameter type addr_t = logic,
    parameter type cache_line_t = logic
) (
    input logic       clk_i,
    input logic       rst_ni,
    // Input Channel - f-n-b Request
    output logic      req_ready_o,
    input  logic      req_valid_i,
    input  mvc_req_t  req_i,
    // Output - Prefetch Request
    input  logic      pf_req_ready_i,
    output logic      pf_req_valid_o,
    output mvc_pf_t   pf_req_o,
    // Output - Inject Request
    input  logic      inj_req_ready_i,
    output logic      inj_req_valid_o,
    output mvc_inj_t  inj_req_o,
    // Output - Burn Request
    input  logic      brn_req_ready_i,
    output logic      brn_req_valid_o,
    output mvc_brn_t  brn_req_o,
    // Sideband Signals
    input  logic      cache_empty_i,
    input  logic      cache_hit_i,
    input  logic      pf_end_prefetch_i
);

  typedef enum logic [2:0] {
    IDLE,
    INJECT_CL,
    PREFETCH_N,
    BURN_CL,
    PREFETCH_CL_N
  } state_t;

  state_t state_n, state_q;
  cache_line_t write_cl_n, write_cl_q;
  cache_line_t read_cl_n, read_cl_q;

  // stage logic
  always_comb begin
    // Default Values
    req_ready_o     = '0;
    pf_req_valid_o  = '0; 
    inj_req_valid_o = '0;
    brn_req_valid_o = '0;

    write_cl_n    = write_cl_q;
    read_cl_n     = read_cl_q;

    pf_req_o.addr_base  = '0;
    pf_req_o.N_cls      = '0;

    inj_req_o = '0;
    brn_req_o = '0;
    
    unique case (state_q)
      IDLE: begin
        req_ready_o = 1'b1;
      end
      INJECT_CL: begin
        inj_req_valid_o = 1'b1;
        inj_req_o.addr = (req_i.data_base_addr+{8'h0,req_i.data_offset});
      end
      // Cache All Prefecth Window 
      PREFETCH_N: begin
        pf_req_valid_o = 1'b1;
        pf_req_o.addr_base  = (req_i.data_base_addr+{8'h0,req_i.data_offset});
        pf_req_o.N_cls      = bfx_mvc_pkg::MVC_PREFECTH_WINDOW-1; 
      end
      BURN_CL: begin
        brn_req_valid_o = 1'b1;
        brn_req_o.acaddr = req_i.burn_acaddr;
        brn_req_o.N_cls = 2-1; // put the number accordingly with the number of cl to prefetch. Example right now, 2
      end
      // Prefetch CL + N, where N is the size of the prefecth window.
      // ter um bitmap a indicar o estado das cl na PF window 
      PREFETCH_CL_N: begin
        pf_req_o.N_cls      = 0; // 0 becauuse the prefecth is N_cls+1
        pf_req_o.addr_base  = (req_i.data_base_addr+{8'h0,req_i.data_offset}) +
                               bfx_mvc_pkg::MVC_PREFECTH_WINDOW*bfx_pkg::CACHE_LINE_SIZE_BYTES;
        pf_req_valid_o      = 1'b1;
      end
      default: ;
    endcase
  end

  // Next stage logic
  always_comb begin
    state_n = state_q;

    unique case (state_q)
      IDLE: begin
        if(req_valid_i) state_n = INJECT_CL;
        else state_n = state_q;
      end
      INJECT_CL: begin
        if(cache_hit_i && inj_req_ready_i) state_n = BURN_CL; 
        else if(inj_req_ready_i) state_n = PREFETCH_N; 
        else state_n = state_q;
      end
      PREFETCH_N: begin
        if(pf_end_prefetch_i) state_n = INJECT_CL;
        else state_n = state_q;
      end
      BURN_CL: begin
        if(brn_req_ready_i) state_n = PREFETCH_CL_N; 
        else state_n = state_q;
      end
      PREFETCH_CL_N: begin
        if(pf_end_prefetch_i) state_n = IDLE;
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
      state_q <= IDLE;
      write_cl_q    <= '0;
      read_cl_q     <= '0;
    end else begin
      state_q <= state_n;
      write_cl_q    <= write_cl_n;
      read_cl_q     <= read_cl_n;
    end
  end


endmodule
