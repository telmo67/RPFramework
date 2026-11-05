module bram_counters #(
    parameter int unsigned COUNTER_SIZE_BITS            = 32,
    parameter int unsigned NUM_SETS                     = 1024,
    parameter int unsigned NUM_BANKS                    = 2,
    parameter int unsigned BRAM_DEPTH                   = NUM_SETS*NUM_BANKS,
    parameter int unsigned BRAM_ADDR_BITS               = $clog2(BRAM_DEPTH)
) (
    // Global Signals
    input   logic                           clk_i,
    input   logic                           rst_ni,   
    // Port A
    input  logic                            bram_a_en_i,
    input  logic                            bram_a_we_i,
    input  logic [BRAM_ADDR_BITS-1:0]       bram_a_addr_i,
    input  logic [COUNTER_SIZE_BITS-1:0]    bram_a_wdata_i,
    output logic [COUNTER_SIZE_BITS-1:0]    bram_a_rdata_o,

    // Port B
    input  logic                            bram_b_en_i,
    input  logic                            bram_b_we_i,
    input  logic [BRAM_ADDR_BITS-1:0]       bram_b_addr_i,
    input  logic [COUNTER_SIZE_BITS-1:0]    bram_b_wdata_i,
    output logic [COUNTER_SIZE_BITS-1:0]    bram_b_rdata_o
);

    // WARNING: Does not support run-time internal reset.
    // WARNING: Avoid writing to the same address on both ports on the same cycle, undefined behaviour.

    (* ram_style = "block" *)
    logic [COUNTER_SIZE_BITS-1:0] counter_mem [0:BRAM_DEPTH-1];

    initial begin
        for (int i = 0; i < BRAM_DEPTH; i++) begin
            counter_mem[i] = '0;
        end
    end

    // Port A
    always_ff @(posedge clk_i) begin
        if (bram_a_en_i) begin
            if (bram_a_we_i) begin
                counter_mem[bram_a_addr_i] <= bram_a_wdata_i;
            end
            bram_a_rdata_o <= counter_mem[bram_a_addr_i];
        end
    end

    // Port B
    always_ff @(posedge clk_i) begin
        if (bram_b_en_i) begin
            if (bram_b_we_i) begin
                counter_mem[bram_b_addr_i] <= bram_b_wdata_i;
            end
            bram_b_rdata_o <= counter_mem[bram_b_addr_i];
        end
    end
    
endmodule