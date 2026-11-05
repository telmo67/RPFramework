module port_mux #(
    parameter int unsigned COUNTER_SIZE_BITS = 32,
    parameter int unsigned BRAM_ADDR_BITS = 11
) (
    // Slave Port 1
    input logic                         bram_b1_en,
    input logic                         bram_b1_we,
    input logic [BRAM_ADDR_BITS-1:0]    bram_b1_addr,
    input logic [COUNTER_SIZE_BITS-1:0] bram_b1_wdata,
    output logic [COUNTER_SIZE_BITS-1:0] bram_b1_rdata,
    
    // Slave Port 2
    input logic                         bram_b2_en,
    input logic                         bram_b2_we,
    input logic [BRAM_ADDR_BITS-1:0]    bram_b2_addr,
    input logic [COUNTER_SIZE_BITS-1:0] bram_b2_wdata,
    output logic [COUNTER_SIZE_BITS-1:0] bram_b2_rdata,
    
    // Master Port
    output logic                         bram_b_en,
    output logic                         bram_b_we,
    output logic [BRAM_ADDR_BITS-1:0]    bram_b_addr,
    output logic [COUNTER_SIZE_BITS-1:0] bram_b_wdata,
    input logic [COUNTER_SIZE_BITS-1:0] bram_b_rdata,

    // Select Signal
    input logic                         sel_i
);

    always_comb begin
        bram_b_en    = 1'b0;
        bram_b_we    = 1'b0;
        bram_b_addr  = '0;
        bram_b_wdata = '0;

        bram_b1_rdata = '0;
        bram_b2_rdata = '0;

        unique case (sel_i)
            1'b0: begin
                bram_b_en    = bram_b1_en;
                bram_b_we    = bram_b1_we;
                bram_b_addr  = bram_b1_addr;
                bram_b_wdata = bram_b1_wdata;

                bram_b1_rdata = bram_b_rdata;
            end

            1'b1: begin
                bram_b_en    = bram_b2_en;
                bram_b_we    = bram_b2_we;
                bram_b_addr  = bram_b2_addr;
                bram_b_wdata = bram_b2_wdata;

                bram_b2_rdata = bram_b_rdata;
            end
        endcase
    end

endmodule