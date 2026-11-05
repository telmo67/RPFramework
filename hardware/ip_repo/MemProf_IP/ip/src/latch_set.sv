module latch_set #(
    parameter int unsigned NUM_SETS = 1024,
    parameter int unsigned CACHE_LINE_SIZE_BYTES = 64,
    parameter int unsigned COUNTER_SIZE_BITS = 32,
    parameter int unsigned BRAM_ADDR_BITS = 11,
    parameter int unsigned NUM_BANKS = 2
) (
    input   logic                                           clk_i,
    input   logic                                           rst_ni,

    // Enable Set Latching
    input   logic                                           en_i,

    // Framework IP Interface - Snoop
    // Request
    input   logic                                           req_valid_i, 
    output  logic                                           req_ready_o,
    input   logic                                  [54 : 0] req_i,             
    // Response 
    output  logic                                           resp_valid_o, 
    input   logic                                           resp_ready_i,
    output  logic                                 [523 : 0] resp_o,

    // BRAM Port Access
    output logic                                            bram_en_o,
    output logic                                            bram_we_o,
    output logic [BRAM_ADDR_BITS-1:0]                       bram_addr_o,
    output logic [COUNTER_SIZE_BITS-1:0]                    bram_wdata_o,
    input  logic [COUNTER_SIZE_BITS-1:0]                    bram_rdata_i,

    // Sniff ID
    input   logic                                   [6 : 0] latch_id_i,

    // Active Bank Definition from Clear Set
    input  logic [$clog2(NUM_BANKS)-1:0]                    active_bank_i,

    // Debug Signals
    output  logic                                           state_o,
    output  logic                  [$clog2(NUM_SETS)-1 : 0] set_o
);

    typedef enum logic { 
        REQ,
        RESP
    } state_t;

    state_t state_q, state_n;

    // Address Index
    localparam int unsigned  OFFSET_BITS    = $clog2(CACHE_LINE_SIZE_BYTES);
    localparam int unsigned  SET_BITS       = $clog2(NUM_SETS);

    logic [54:0] req_q, req_n;

    logic [SET_BITS-1:0] set_q, set_n;

    logic [$clog2(NUM_BANKS)-1:0] bank_q, bank_n;

    assign state_o = state_q;
    assign set_o = set_q;

    // State Logic
    always_comb begin
        // Default Values
        req_n = req_q;
        req_ready_o = 1'b0;

        resp_valid_o = 1'b0;
        resp_o = '0;

        set_n = set_q;

        bank_n = bank_q;
        
        bram_en_o = 1'b0;
        bram_we_o = 1'b0;
        bram_addr_o = '0;
        bram_wdata_o = '0;  

        unique case(state_q)
            REQ: begin
                // Latch Snoop Request
                req_ready_o = 1'b1;
                req_n = req_i;

                if (req_valid_i) begin
                    // Extract Set Number From Request
                    set_n = req_i[19:10];
                    bram_en_o = 1'b1;
                    bram_addr_o = {active_bank_i, req_i[19:10]};
                    bank_n = active_bank_i;
                end
            end
            RESP: begin
                resp_valid_o = 1'b1;
                resp_o[523:517] = req_q[54:48];
                resp_o[516:512] = '0;
                resp_o[511:0] = '0;

                if (resp_ready_i && (req_q[54:48] == latch_id_i) && en_i) begin
                    bram_en_o = 1'b1;
                    bram_we_o = 1'b1;
                    bram_addr_o = {bank_q, set_q};
                    bram_wdata_o = bram_rdata_i + 1'b1;
                end
            end
            default: begin

            end
        endcase
    end

    // Transition Logic
    always_comb begin
        state_n = state_q;

        unique case(state_q)
            REQ: begin
                if (req_valid_i) state_n = RESP;
            end
            RESP: begin
                if (resp_ready_i) state_n = REQ;
            end
            default: begin

            end
        endcase
    end

    always_ff @(posedge clk_i or negedge rst_ni) begin
        if (!rst_ni) begin
            state_q <= REQ;
            req_q <= '0;
            set_q <= '0;
            bank_q <= '0;
        end
        else begin
            state_q <= state_n;
            req_q <= req_n;
            set_q <= set_n;
            bank_q <= bank_n;
        end
    end

endmodule