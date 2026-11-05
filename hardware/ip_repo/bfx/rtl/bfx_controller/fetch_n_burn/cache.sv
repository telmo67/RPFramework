
module cache #(
    parameter int unsigned CACHE_LINE_SIZE  = 512, 
    parameter int unsigned ADDR_WIDTH       = 32, 
    parameter int unsigned DEPTH            = 4,  // needs to be power of 2
    parameter type data_t                   = logic [CACHE_LINE_SIZE-1:0],
    parameter type addr_t                   = logic [ADDR_WIDTH-1:0],
    parameter type cache_set_t              = logic
) (
    input logic         clk_i,
    input logic         rst_ni,
    // Addr. If hit, hit = 1 else hit = 0. This is combinational
    input addr_t        addr_i,
    output logic        hit_o,
    // Data in
    input  data_t       cl_i,
    // Should be a pulse. When hit_o = 1, means the data is cached
    input  logic        push_cl_i,
    // Data out, the cl_o data is only valid if hit_o = 1
    output data_t       cl_o,
    output logic        empty_o
);
    
    // Get the index from the addr to select the cache_set
    `define CACHE_INDEX addr_i[($clog2(DEPTH)+6)-1:6]

    cache_set_t [DEPTH-1:0] cache_set_n, cache_set_q;
    logic   [DEPTH-1:0] hit;
    logic   empty_n, empty_q;

    for (genvar i = 0; i < DEPTH; i++) begin: gen_cache
        assign hit[i] = (cache_set_q[i].addr == (addr_i & ~40'b11_1111));
    end

    // stage logic
    always_comb begin

        cache_set_n = cache_set_q;

        empty_n = empty_q;
        empty_o = empty_q;

        // always output the cache line selected by CACHE_INDEX, however the 
        // user should only accept it if hit_o = 1
        cl_o  = cache_set_q[`CACHE_INDEX].cache_line;
        hit_o = hit[`CACHE_INDEX];

        if(push_cl_i) begin
            cache_set_n[`CACHE_INDEX].cache_line = cl_i;
            cache_set_n[`CACHE_INDEX].addr     = (addr_i & ~40'b11_1111); // cache line aligned
            empty_n = 1'b0; 
        end
    end

  // Sequential process
  always_ff @(posedge clk_i or negedge rst_ni) begin
    if (!rst_ni) begin
      cache_set_q <= '0;
      empty_q     <= 1'b1;
    end else begin
      empty_q     <= empty_n;
      cache_set_q <= cache_set_n;
    end
  end

endmodule
