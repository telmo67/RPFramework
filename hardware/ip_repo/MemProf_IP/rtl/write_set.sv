module write_set #(
    parameter int unsigned NUM_SETS = 1024,
    parameter int unsigned FPGA_CLK_HZ = 150000000,
    parameter int unsigned SAMPLING_HZ = 1,
    parameter int unsigned COUNTER_SIZE_BITS = 32,
    parameter int unsigned DATA_BETWEEN_IRQ_BYTES = 65536,
    parameter int unsigned NUM_IRQ_BEFORE_LOOP = 4,      
    parameter int unsigned GIC_PULSE_TICKS = 4,
    parameter int unsigned GIC_FREQ_HZ = 100000000,
    parameter int unsigned NUM_BANKS = 2,
    parameter int unsigned BRAM_ADDR_BITS = $clog2(NUM_SETS * NUM_BANKS)
) (
    input   logic                                           clk_i,
    input   logic                                           rst_ni,

    // Enable Set Writing
    input   logic                                           en_i,

    // Framework IP Interface - Instruction
    input   logic                                           instr_ready_i, 
    output  logic                                           instr_valid_o,
    output  logic                                  [63 : 0] instr_o,   
    // Framework IP Interface - Data
    input   logic                                           data_ready_i, 
    output  logic                                           data_valid_o,
    output  logic                                [1023 : 0] data_o,

    // Framework IP Interface - Response
    output  logic                                          resp_ready_o, 
    input   logic                                          resp_valid_i,
    input   logic                               [1033 : 0] resp_i,

    // BRAM Port Access
    output logic                                            bram_en_o,
    output logic                                            bram_we_o,
    output logic [BRAM_ADDR_BITS-1:0]                       bram_addr_o,
    output logic [COUNTER_SIZE_BITS-1:0]                    bram_wdata_o,
    input  logic [COUNTER_SIZE_BITS-1:0]                    bram_rdata_i,

    // Clear Latch Signal
    output logic                                            latch_clear_o,  

    // Interrupt Signal
    output logic                                            irq_o,

    // Sniff ID
    output logic                                    [6 : 0] latch_id_o,

    // BRAM Port In-Use (High Priority Definition)
    output logic                                            used_o,

    // Active Bank Definition from Clear Set
    input  logic [$clog2(NUM_BANKS)-1:0]                    active_bank_i,

    // Debug Signals    
    output logic                                    [3 : 0] state_o,
    output logic                                   [31 : 0] delay_cycles_o  
);

    // Sniff All Snoops
    localparam logic [63:0]     SNIFF_SNP_INSTRUCTION_DEF = {4'b1000, 3'b000, 3'b011, 44'h00000000000, 3'h0, 7'h00};
    
    // Stop Sniff Template
    localparam logic [63:0]     END_SNIFF_INSTRUCTION_DEF = {4'b1001, 3'b000, 3'b011, 44'h00000000000, 3'h0, 7'h00};
    
    // AXI Write
    localparam logic [43:0]     MEM_BASE_ADDR             = 44'h000FFFC0000;
    localparam logic [63:0]     MEMWR_INSTRUCTION_DEF     = {4'b0001, 3'b000, 3'b001, MEM_BASE_ADDR, 3'h7, 7'h00}; 

    // Memory Barrier
    localparam logic [63:0]     MEMBRR_INSTRUCTION_DEF    = {4'b0100, 3'b000, 3'b011, 44'h00000000000, 3'h0, 7'h00};      

    // Delay between Write Operations
    localparam longint unsigned SAMPLE_CORRECTION_CYCLES  = 3742; // Measured offset from write and sync operations  
    localparam longint unsigned RAW_SAMPLE_PERIOD_CYCLES  = FPGA_CLK_HZ/SAMPLING_HZ;
    localparam longint unsigned SAMPLE_PERIOD_CYCLES      = (RAW_SAMPLE_PERIOD_CYCLES > SAMPLE_CORRECTION_CYCLES) ? RAW_SAMPLE_PERIOD_CYCLES - SAMPLE_CORRECTION_CYCLES : 1;
    localparam int unsigned SAMPLE_COUNTER_BITS           = $clog2(SAMPLE_PERIOD_CYCLES + 1);

    // Counter size for sampling time
    localparam int unsigned TRANSFER_SIZE_BYTES = 128;
    localparam int unsigned TRANSFER_SIZE_BITS = 128*8;

    localparam int unsigned COUNTERS_PER_TRANSFER = TRANSFER_SIZE_BITS / COUNTER_SIZE_BITS;
    localparam int unsigned COLLECT_COUNTER_BITS = $clog2(COUNTERS_PER_TRANSFER + 1);

    localparam int unsigned COUNTER_SIZE_BYTES = COUNTER_SIZE_BITS/8;
    localparam int unsigned TOTAL_COUNTER_BYTES = NUM_SETS * COUNTER_SIZE_BYTES;
    localparam int unsigned NUM_WRITES_PER_WINDOW = (TOTAL_COUNTER_BYTES + TRANSFER_SIZE_BYTES - 1)/TRANSFER_SIZE_BYTES;

    localparam int unsigned BYTES_PER_WINDOW = NUM_WRITES_PER_WINDOW*TRANSFER_SIZE_BYTES;
    localparam int unsigned NUM_WINDOWS_BETWEEN_IRQ = (DATA_BETWEEN_IRQ_BYTES <= BYTES_PER_WINDOW) ? 1 : (DATA_BETWEEN_IRQ_BYTES + BYTES_PER_WINDOW - 1)/BYTES_PER_WINDOW;

    localparam int unsigned LOOP_COUNTER_BITS = (NUM_IRQ_BEFORE_LOOP <= 1) ? 1 : $clog2(NUM_IRQ_BEFORE_LOOP);

    // Interrupt pulse width
    localparam int unsigned PULSE_COUNTER_TICKS = (GIC_PULSE_TICKS * FPGA_CLK_HZ)/GIC_FREQ_HZ;
    localparam int unsigned PULSE_COUNTER_WIDTH = (PULSE_COUNTER_TICKS <= 1) ? 1 : $clog2(PULSE_COUNTER_TICKS);

    localparam int unsigned SET_ADDR_BITS = $clog2(NUM_SETS);

    initial begin
        if (SAMPLING_HZ == 0) begin
            $error("SAMPLING_HZ must be greater than 0.");
        end

        if (COUNTER_SIZE_BITS < 8) begin
            $error("COUNTER_SIZE_BITS must be at least 8.");
        end

        if (COUNTER_SIZE_BITS % 8 != 0) begin
            $error("COUNTER_SIZE_BITS must be byte-aligned.");
        end

        if ((COUNTER_SIZE_BITS & (COUNTER_SIZE_BITS - 1)) != 0) begin
            $error("COUNTER_SIZE_BITS must be a power of two.");
        end

        if ((FPGA_CLK_HZ % SAMPLING_HZ) != 0) begin
            $warning("SAMPLING_HZ does not divide FPGA clock exactly. Sampling period will be truncated.");
        end

        if ((NUM_SETS * COUNTER_SIZE_BITS) % 1024 != 0) begin
            $error("Counter bank size must be a multiple of 128 bytes.");
        end

        if (DATA_BETWEEN_IRQ_BYTES % BYTES_PER_WINDOW != 0) begin
            $error("DATA_BETWEEN_IRQ_BYTES must be an integer multiple of BYTES_PER_WINDOW.");
        end

        if (NUM_IRQ_BEFORE_LOOP == 0) begin
            $error("NUM_IRQ_BEFORE_LOOP must be greater than 0.");
        end

    end

    typedef enum logic [3:0] {
        IDLE,
        SNIFF_REQ,
        SNIFF_RESP,
        WAIT,
        COLLECT_REQ,
        COLLECT_RESP,
        WRITE_REQ,
        WRITE_RESP,
        SYNC_REQ,
        SYNC_RESP,
        IRQ,
        CLR_REQ,
        CLR_RESP
    } state_t;

    state_t state_q, state_n;

    logic [PULSE_COUNTER_WIDTH-1:0] pulse_cnt_q, pulse_cnt_n;

    // Counter Latch
    logic [SAMPLE_COUNTER_BITS-1:0] count_q, count_n;

    // Write Counter
    logic [$clog2(NUM_WRITES_PER_WINDOW+1)-1:0] write_count_q, write_count_n;

    // Total Transfer Counter
    logic [$clog2(NUM_WINDOWS_BETWEEN_IRQ+1)-1:0] total_count_q, total_count_n;

    // Loop Counter
    logic [LOOP_COUNTER_BITS-1:0] loop_count_q, loop_count_n;

    // Transfer Register
    logic [TRANSFER_SIZE_BITS-1:0] data_buf_q, data_buf_n;

    // BRAM Data Collerctor Counter
    logic [COLLECT_COUNTER_BITS-1:0] collect_count_q, collect_count_n;

    logic [$clog2(NUM_BANKS)-1:0] read_bank_q, read_bank_n;

    logic [SET_ADDR_BITS-1:0] set_addr;

    // Handshake Latches
    logic instr_hs_q, instr_hs_n;
    logic data_hs_q, data_hs_n;     

    // Sniff Snoop Response ID Latch
    logic [6:0] id_q, id_n;

    assign latch_id_o = id_q;

    assign state_o = state_q;

    assign delay_cycles_o = SAMPLE_PERIOD_CYCLES;

    // Assert port used signal upon enabling BRAM access
    assign used_o = (state_q == COLLECT_REQ) || (state_q == COLLECT_RESP);

    // State Logic
    always_comb begin
        // Default Values
        id_n = id_q;

        instr_valid_o = 1'b0;
        instr_o = '0;

        data_valid_o = 1'b0;
        data_o = '0;

        resp_ready_o = 1'b0;

        count_n = count_q; 

        write_count_n = write_count_q;

        total_count_n = total_count_q;

        loop_count_n = loop_count_q;

        data_buf_n = data_buf_q;

        collect_count_n = collect_count_q;

        read_bank_n = read_bank_q;

        bram_en_o = 1'b0;
        bram_we_o = 1'b0;
        bram_addr_o = '0;
        bram_wdata_o = '0;

        instr_hs_n = instr_hs_q;
        data_hs_n = data_hs_q;

        latch_clear_o = 1'b0;

        irq_o = 1'b0;

        set_addr = '0;

        pulse_cnt_n = pulse_cnt_q;

        unique case (state_q)
            IDLE: begin
                // Reset ID
                id_n = '0;
                // Reset Counter
                count_n = '0;
                // Reset Latched Handshakes
                instr_hs_n = 1'b0;
                data_hs_n = 1'b0;
            end 
            SNIFF_REQ: begin
                // Issue SniffSnp Instruction
                instr_valid_o = 1'b1;
                instr_o = SNIFF_SNP_INSTRUCTION_DEF;
            end
            SNIFF_RESP: begin
                // Latch ID from Response 
                resp_ready_o = 1'b1;
                if (resp_i[1033:1032] == 2'h3) begin
                    id_n = resp_i[6:0];
                end
            end
            WAIT: begin
                // Count for SAMPLE_PERIOD_CYCLES
                count_n = count_q + 1;
                // Clear Write Count
                write_count_n = '0;
                // Clear IRQ Pulse Counter
                pulse_cnt_n = '0;

                if (count_q == SAMPLE_PERIOD_CYCLES - 1) begin
                    read_bank_n = active_bank_i;
                end
            end
            COLLECT_REQ: begin
                // Collect transfer data from counters in BRAM
                bram_en_o = 1'b1;
                set_addr = SET_ADDR_BITS'(write_count_q*COUNTERS_PER_TRANSFER + collect_count_q);
                bram_addr_o = {read_bank_q, set_addr};
            end
            COLLECT_RESP: begin
                // Store them in the transfer buffer
                data_buf_n[collect_count_q*COUNTER_SIZE_BITS +: COUNTER_SIZE_BITS] = bram_rdata_i;
                if (collect_count_q == COUNTERS_PER_TRANSFER - 1) begin
                    collect_count_n = '0;
                end else begin
                    collect_count_n = collect_count_q + 1'b1;
                end
            end
            WRITE_REQ: begin
                // Reset Counter Value
                count_n = '0;
                // Send IssueMemWr Instruction
                instr_valid_o = !instr_hs_q;
                instr_o = {4'b0001, 3'b000, 3'b001, MEM_BASE_ADDR + (loop_count_q*DATA_BETWEEN_IRQ_BYTES) + ((total_count_q*NUM_WRITES_PER_WINDOW + write_count_q) << 7), 3'h7, 7'h00};

                // Send Set Data
                data_valid_o = !data_hs_q;
                data_o =  data_buf_q;

                // Latch Handshakes
                if (instr_valid_o && instr_ready_i) instr_hs_n = 1'b1;
                if (data_valid_o && data_ready_i) data_hs_n = 1'b1;

                // Increment Write Counter
                if (instr_hs_q && data_hs_q) write_count_n =  write_count_q + 1;
            end
            WRITE_RESP: begin
                // Clear Transfer Buffer
                data_buf_n = '0;
                // Reset Latched Handshakes
                instr_hs_n = 1'b0;
                data_hs_n = 1'b0;
                // Assert Response Ready Signal
                resp_ready_o = 1'b1;

                if (resp_valid_i && !resp_i[7] && write_count_q == NUM_WRITES_PER_WINDOW) begin
                    latch_clear_o = 1'b1;

                    if (total_count_q < NUM_WINDOWS_BETWEEN_IRQ - 1) begin
                        total_count_n = total_count_q + 1'b1;
                    end
                end
            end
            SYNC_REQ: begin
                // Issue IssueBrr Instruction
                instr_valid_o = 1'b1;
                instr_o = MEMBRR_INSTRUCTION_DEF;
            end
            SYNC_RESP: begin
                resp_ready_o = 1'b1;
            end
            IRQ: begin
                irq_o = 1'b1;
                pulse_cnt_n = pulse_cnt_q + 1;

                if (pulse_cnt_q == PULSE_COUNTER_TICKS - 1) begin
                    total_count_n = '0; 

                    if (loop_count_q == NUM_IRQ_BEFORE_LOOP - 1) begin
                        loop_count_n = '0;
                    end
                    else begin
                        loop_count_n = loop_count_q + 1;
                    end
                end
            end
            CLR_REQ: begin
                instr_valid_o = 1'b1;
                instr_o = END_SNIFF_INSTRUCTION_DEF | {57'b0, id_q};
            end
            CLR_RESP: begin
                resp_ready_o = 1'b1;
            end
            default: begin

            end
        endcase
    end

    // Transition Logic
    always_comb begin
        state_n = state_q;
        unique case (state_q)
            IDLE: begin
                if (en_i) state_n = SNIFF_REQ;
            end 
            SNIFF_REQ: begin
                if (instr_ready_i) state_n = SNIFF_RESP;
            end
            SNIFF_RESP: begin
                if (resp_valid_i && !resp_i[7]) state_n = WAIT;
                else if (resp_valid_i) state_n = SNIFF_REQ;
            end
            WAIT: begin
                if (count_q == SAMPLE_PERIOD_CYCLES - 1) state_n = COLLECT_REQ;
            end
            COLLECT_REQ: begin
                state_n = COLLECT_RESP;
            end
            COLLECT_RESP: begin
                if (collect_count_q == COUNTERS_PER_TRANSFER - 1) state_n = WRITE_REQ;
                else state_n = COLLECT_REQ;
            end
            WRITE_REQ: begin
                if (instr_hs_q && data_hs_q) state_n = WRITE_RESP;
            end
            WRITE_RESP: begin
                if (resp_valid_i && !resp_i[7] && write_count_q < NUM_WRITES_PER_WINDOW) state_n = COLLECT_REQ;
                else if (resp_valid_i && !resp_i[7] && total_count_q < NUM_WINDOWS_BETWEEN_IRQ - 1) state_n = WAIT;
                else if (resp_valid_i && !resp_i[7]) state_n = SYNC_REQ;
                else if (resp_valid_i) state_n = WRITE_REQ;
            end
            SYNC_REQ: begin
                if (instr_ready_i) state_n = SYNC_RESP;
            end
            SYNC_RESP: begin
                if (resp_valid_i && !resp_i[7]) state_n = IRQ;
                else if (resp_valid_i) state_n = SYNC_REQ;
            end
            IRQ: begin
                if (!en_i && (pulse_cnt_q == PULSE_COUNTER_TICKS - 1)) state_n = CLR_REQ;
                else if (pulse_cnt_q == PULSE_COUNTER_TICKS - 1) state_n = WAIT;
            end
            CLR_REQ: begin
                if (instr_ready_i) state_n = CLR_RESP;
            end
            CLR_RESP: begin
                if (resp_valid_i && resp_i[6:0] == id_q) state_n = IDLE;
            end
            default: begin

            end
        endcase
    end

    always_ff @(posedge clk_i or negedge rst_ni) begin
        if (!rst_ni) begin
            state_q <= IDLE;
            id_q <= '0;
            count_q <= '0;
            instr_hs_q <= 1'b0;
            data_hs_q <= 1'b0;
            write_count_q <= '0; 
            pulse_cnt_q <= '0;
            total_count_q <= '0;
            loop_count_q <= '0;
            data_buf_q <= '0;
            collect_count_q <= '0;
            read_bank_q <= '0;
        end 
        else begin
            state_q <= state_n;
            id_q <= id_n;
            count_q <= count_n;
            instr_hs_q <= instr_hs_n;
            data_hs_q <= data_hs_n;
            write_count_q <= write_count_n;
            pulse_cnt_q <= pulse_cnt_n;
            total_count_q <= total_count_n;
            loop_count_q <= loop_count_n;
            data_buf_q <= data_buf_n;
            collect_count_q <= collect_count_n;
            read_bank_q <= read_bank_n;
        end
    end

endmodule