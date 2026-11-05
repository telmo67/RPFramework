
module fetch_n_burn_cache #(
    parameter int unsigned DEPTH  = 4,  // needs to be power of 2
    parameter type data_t         = logic, 
    parameter type addr_t         = logic, 
    parameter type cache_set_t    = logic
) (
    input  logic        clk_i,
    input  logic        rst_ni,
    // Input Channel -  Data in
    output logic        write_cl_ready_o,
    input  logic        write_cl_valid_i,
    input  cache_set_t  write_cl_i,
    // Input Channel -  Read Addr
    output logic        read_cl_addr_ready_o,
    input  logic        read_cl_addr_valid_i,
    input  addr_t     read_cl_addr_i,
    // Output Channel -  Data out
    input  logic        read_cl_ready_i,
    output logic        read_cl_valid_o,
    output data_t       read_cl_o,
    // Sideband Signals
    output logic        hit_o,
    output logic        empty_o
);
  
  addr_t cache_addr;

  typedef enum logic [2:0] {
    IDLE,
    WRITE_CL,
    READ_CL
  } state_t;

  state_t state_n, state_q;

  cache #(
    .addr_t (addr_t),
    .data_t (bfx_pkg::cache_line_t),
    .cache_set_t (cache_set_t),
    .DEPTH  (bfx_mvc_pkg::MVC_CACHE_SIZE)
  ) i_cache (
    .clk_i      (clk_i),
    .rst_ni     (rst_ni),
    // Addr. If hit, hit = 1 else hit = 0. This is combinational
    .addr_i     (cache_addr),
    .hit_o      (hit_o),
    // Data in
    .cl_i       (write_cl_i.cache_line),
    // Should be a pulse. When hit_o = 1, means the data is cached
    .push_cl_i  (write_cl_valid_i),
    // Data out, the cl_o data is only valid if hit_o = 1
    .cl_o       (read_cl_o),
    .empty_o    (empty_o)
  );

  // stage logic
  always_comb begin
    // Default Values
    write_cl_ready_o      = 0;
    read_cl_addr_ready_o  = 0;
    read_cl_valid_o       = 0;

    // By default, output
    cache_addr = write_cl_valid_i ? write_cl_i.addr : read_cl_addr_i;

    unique case (state_q)
      IDLE: begin
        read_cl_addr_ready_o = 1;
      end
      WRITE_CL: begin
        write_cl_ready_o = 1;
      end
      READ_CL: begin
        read_cl_valid_o = 1;
      end
      default: ;
    endcase
  end

  // Next stage logic
  always_comb begin
    state_n = state_q;

    unique case (state_q)
      IDLE: begin
        if (write_cl_valid_i) state_n = WRITE_CL;
        else if (read_cl_addr_valid_i) state_n = READ_CL;
        else state_n = state_q;
      end
      WRITE_CL: begin
        state_n = IDLE;
      end
      READ_CL: begin
        if(read_cl_ready_i) state_n = IDLE;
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
    end else begin
        state_q     <= state_n;
    end
  end

endmodule
