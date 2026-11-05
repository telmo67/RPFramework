
module fetch_n_burn_prefetch #(
    // BFX Monitor Vetted Code struct type
    parameter type mvc_pf_t = logic,
    parameter type cache_set_t  = logic,
    parameter type mi_read_req_t = logic,
    parameter type mi_read_resp_t = logic
) (
    input logic                     clk_i,
    input logic                     rst_ni,
    // Input Channel - Cache Request
    output logic                    req_ready_o,
    input  logic                    req_valid_i,
    input  mvc_pf_t                 req_i,
    // Output - Cache Response
    input  logic                    rsp_ready_i,
    output logic                    rsp_valid_o,
    output cache_set_t              rsp_o,
    // Output - Read Request
    input  logic                    read_req_ready_i,
    output logic                    read_req_valid_o,
    output mi_read_req_t            read_req_o,
    // Input - Read Response (Including Data)
    output logic                    read_resp_ready_o,
    input  logic                    read_resp_valid_i,
    input  mi_read_resp_t           read_resp_i,
    // Sideband Signals
    output logic                    end_pf_o
);

  typedef enum logic [2:0] {
    IDLE,
    PREFETCH,
    READ_REQ,
    RCV_CL,
    RSP
  } state_t;

    state_t state_n, state_q;
    mi_read_req_t read_req_n, read_req_q;
    cache_set_t rsp_n, rsp_q;
    logic [$clog2(bfx_mvc_pkg::MVC_CACHE_SIZE)-1:0] prefetech_req_count_n, prefetech_req_count_q;

  // stage logic
  always_comb begin
    // Default Values
    req_ready_o  = '0;
    read_resp_ready_o = '0;
    read_req_valid_o  = '0;
    rsp_valid_o = 0;
    end_pf_o = 0;

    read_req_o  = read_req_q;
    read_req_n  = read_req_q;

    rsp_n = rsp_q;
    rsp_o = rsp_q;

    prefetech_req_count_n = prefetech_req_count_q;

    unique case (state_q)
      IDLE: begin
        req_ready_o = 1'b1;
        prefetech_req_count_n = 0;
      end
      PREFETCH: begin
        read_req_n.addr = req_i.addr_base + (prefetech_req_count_q * bfx_pkg::CACHE_LINE_SIZE_BYTES);
      end
      READ_REQ: begin
        read_req_valid_o = 1'b1;
      end
      RCV_CL: begin
        read_resp_ready_o = 1'b1;
        rsp_n.cache_line = read_resp_i.cache_line; 
        rsp_n.addr = read_req_q.addr;
      end
      RSP: begin
        rsp_valid_o = 1'b1;
        if(rsp_ready_i)
          prefetech_req_count_n = prefetech_req_count_q + 1;
        if(rsp_ready_i && (prefetech_req_count_q == req_i.N_cls))
          end_pf_o = 1'b1;
      end
      default: ;
    endcase
  end

  // Next stage logic
  always_comb begin
    state_n = state_q;

    unique case (state_q)
      IDLE: begin
        if (req_valid_i ) state_n = PREFETCH;
        else state_n = state_q;
      end
      PREFETCH: begin
        state_n = READ_REQ;
      end
      READ_REQ: begin
        if(read_req_ready_i) state_n = RCV_CL;
        else state_n = state_q;
      end
      RCV_CL: begin
        if(read_resp_valid_i) state_n = RSP;
        else state_n = state_q;
      end
      RSP: begin
        if(rsp_ready_i && (prefetech_req_count_q != req_i.N_cls)) state_n = PREFETCH;
        else if(rsp_ready_i && (prefetech_req_count_q == req_i.N_cls)) state_n = IDLE;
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
        state_q     <= IDLE;
        read_req_q  <= '0;
        rsp_q        <= '0;
        prefetech_req_count_q <= '0;
    end else begin
        state_q     <= state_n;
        read_req_q  <= read_req_n;
        rsp_q        <= rsp_n;
        prefetech_req_count_q <= prefetech_req_count_n;
    end
  end

endmodule
