module clear_set #(
    parameter int unsigned NUM_SETS = 1024,
    parameter int unsigned CACHE_LINE_SIZE_BYTES = 64,
    parameter int unsigned COUNTER_SIZE_BITS = 32,
    parameter int unsigned BRAM_ADDR_BITS = 11,
    parameter int unsigned NUM_BANKS = 2
) (
    input   logic                                           clk_i,
    input   logic                                           rst_ni,

    // BRAM Port Access
    output logic                                            bram_en_o,
    output logic                                            bram_we_o,
    output logic [BRAM_ADDR_BITS-1:0]                       bram_addr_o,
    output logic [COUNTER_SIZE_BITS-1:0]                    bram_wdata_o,
    input  logic [COUNTER_SIZE_BITS-1:0]                    bram_rdata_i,

    // Clear Signal and Clear Buffer functionality
    input  logic                                            clear_i,
    input  logic                                            clr_irq_i,

    // Active Bank to Latch Set
    output logic                                            active_bank_o,

    // BRAM Port In-Use (Low Priority Definition)
    input logic                                             used_i
);

    // Address Index
    localparam int unsigned  OFFSET_BITS    = $clog2(CACHE_LINE_SIZE_BYTES);
    localparam int unsigned  SET_BITS       = $clog2(NUM_SETS);

    logic [$clog2(NUM_BANKS)-1:0] active_bank_q, active_bank_n;
    logic [$clog2(NUM_BANKS)-1:0] clear_bank_q, clear_bank_n;

    logic clear_q, clear_n;
    logic clr_irq_q, clr_irq_n;
    logic clr_pulse;
    assign clr_pulse = (clear_i & ~clear_q) | (clr_irq_i & ~clr_irq_q);

    logic clr_busy_q, clr_busy_n;
    logic [SET_BITS-1:0] clr_idx_q, clr_idx_n;

    assign active_bank_o = active_bank_q;

    // State logic
    always_comb begin
        bram_en_o = 1'b0;
        bram_we_o = 1'b0;
        bram_addr_o = '0;
        bram_wdata_o = '0;

        // Clear Logic
        clear_n = clear_i;
        clr_irq_n = clr_irq_i;

        active_bank_n = active_bank_q;
        clear_bank_n = clear_bank_q;

        clr_busy_n = clr_busy_q;
        clr_idx_n = clr_idx_q;
        if (clr_pulse && !clr_busy_q) begin
            clear_bank_n = active_bank_q;
            if (active_bank_q == NUM_BANKS -1) active_bank_n = '0;
            else active_bank_n = active_bank_q + 1;
            clr_busy_n = 1'b1;
            clr_idx_n  = '0;
        end

        if (clr_busy_q && !used_i) begin
            bram_en_o = 1'b1;
            bram_we_o = 1'b1;
            bram_addr_o = {clear_bank_q, clr_idx_q};
            bram_wdata_o = '0;

            if (clr_idx_q == NUM_SETS-1) begin
                clr_busy_n = 1'b0;
                clr_idx_n  = '0;
            end 
            else begin
                clr_idx_n = clr_idx_q + 1'b1;
            end
        end

    end

    always_ff @(posedge clk_i or negedge rst_ni) begin
        if (!rst_ni) begin
            clear_q <= 1'b0;
            clr_irq_q <= 1'b0;
            clr_busy_q <= 1'b0;
            active_bank_q <= '0;
            clear_bank_q <= '0;
            clr_idx_q <= '0;
        end
        else begin
            clear_q <= clear_n;
            clr_irq_q <= clr_irq_n;
            clr_busy_q <= clr_busy_n;
            active_bank_q <= active_bank_n;
            clear_bank_q <= clear_bank_n;
            clr_idx_q <= clr_idx_n;
        end
    end

endmodule