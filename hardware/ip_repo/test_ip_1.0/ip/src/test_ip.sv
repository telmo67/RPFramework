module test #(
    
) (
    input   logic                                       clk_i,
    input   logic                                       rst_ni,

    // Just to test
    input   logic                                       trigger_i,

    // Framework IP Interface - Instruction
    input   logic                                       instr_ready_i, 
    output  logic                                       instr_valid_o,
    output  logic                              [63 : 0] instr_o,   
    // Framework IP Interface - Data
    input   logic                                       data_ready_i, 
    output  logic                                       data_valid_o,
    output  logic                            [1023 : 0] data_o,

    // Framework IP Interface - Response
    output  logic                                       resp_ready_o, 
    input   logic                                       resp_valid_i,
    input   logic                            [1033 : 0] resp_i,

    // Framework IP Interface - Snoop
    // Request
    output logic                                        snp_usr_req_valid, 
    input  logic                                        snp_usr_req_ready,
    output logic                               [54 : 0] snp_usr_req,             
    // Response
    input  logic                                        snp_usr_resp_valid, 
    output logic                                        snp_usr_resp_ready,
    input  logic                              [523 : 0] snp_usr_resp,

    // Debug
    output  logic                             [511 : 0] rd_data_o,
    output  logic                                       rd_error_o
);

    typedef enum logic [1:0] {
        IDLE,
        PUSH,
        POP,
        WAIT
    } state_t;

    state_t state_q, state_n;

    // Just to test
    localparam logic [63:0]     COHWR_INSTRUCTION_DEF     = {4'b0011, 3'b010, 3'b011, 44'h00040000000, 3'h6, 7'h00};
    localparam logic [63:0]     BRR_INSTRUCTION_DEF       = {4'b0100, 3'b000, 3'b011, 44'h00000000000, 3'h0, 7'h00};
    localparam logic [63:0]     COHRD_INSTRUCTION_DEF     = {4'b0010, 3'b001, 3'b011, 44'h00040000000, 3'h6, 7'h00};
    localparam logic [63:0]     SNIFF_SNP_INSTRUCTION_DEF = {4'b1000, 3'b000, 3'b001, 44'h00040000000, 3'h0, 7'h00};
    localparam logic [63:0]     END_SNIFF_INSTRUCTION_DEF = {4'b1001, 3'b000, 3'b000, 44'h00040000000, 3'h0, 7'h00};
    localparam logic [63:0]     CHN_SNIFF_INSTRUCTION_DEF = {4'b1010, 3'b000, 3'b000, 44'h00040000000, 3'h0, 7'h00};
    localparam logic [1023:0]   DATA_DEF                  = '1;

    logic trigger_q, trigger_n;

    logic trigger_re;

    logic [1:0] instr_cnt_q, instr_cnt_n;

    //logic instr_hs_q, instr_hs_n;
    //logic data_hs_q, data_hs_n;

    // State Logic
    always_comb begin

        instr_valid_o = 1'b0;
        instr_o = '0;
        data_valid_o = 1'b0;
        data_o = '0;
        resp_ready_o = 1'b0;
        rd_data_o = '0;
        rd_error_o = '0;

        trigger_n = trigger_i;
        trigger_re = 1'b0;

        instr_cnt_n = instr_cnt_q;

        //instr_hs_n = instr_hs_q;
        //data_hs_n = data_hs_q;

        unique case (state_q)
            IDLE: begin
                trigger_re = trigger_i && !trigger_q;
            end
            PUSH: begin
                instr_valid_o = 1'b1;
                //instr_valid_o = !instr_hs_q;
                unique case (instr_cnt_q)
                    2'b0: begin
                        //instr_o = SNIFF_SNP_INSTRUCTION_DEF;
                        instr_o = COHRD_INSTRUCTION_DEF;
                    end
                    2'b1: begin
                        instr_o = CHN_SNIFF_INSTRUCTION_DEF;
                    end
                    default: begin
                        instr_o = END_SNIFF_INSTRUCTION_DEF;
                    end
                endcase
                //data_valid_o = !data_hs_q;
                //data_o = DATA_DEF;

                //if (instr_valid_o && instr_ready_i) instr_hs_n = 1'b1;
                //if (data_valid_o && data_ready_i) data_hs_n = 1'b1;

                //if (instr_valid_o && instr_ready_i) begin
                //    instr_cnt_n = instr_cnt_q + 1;
                //end
            end
            POP: begin
                resp_ready_o = 1'b1;
                if (resp_i[1033:1032] == 2'h1) begin
                    rd_data_o = resp_i[519:8];
                    rd_error_o = resp_i[7];
                end
            end
            WAIT: begin
                //instr_hs_n = 1'b0;
                //data_hs_n = 1'b0;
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
                if (trigger_re) state_n = PUSH;
            end
            PUSH: begin
                //if (instr_hs_q && data_hs_q) state_n = WAIT;
                if (instr_valid_o && instr_ready_i) state_n = POP;
            end
            POP: begin
                if (resp_valid_i && resp_ready_o) state_n = WAIT;
            end
            WAIT: begin
                //if (trigger_q == 1'b1 && instr_cnt_q < 2) state_n = PUSH;
                //else state_n = IDLE;
                state_n = IDLE;
            end
            default: begin

            end
        endcase
    end

    always_ff @(posedge clk_i or negedge rst_ni) begin
        if (!rst_ni) begin
            state_q <= IDLE;
            trigger_q <= 1'b0;
            //instr_hs_q <= 1'b0;
            //data_hs_q <= 1'b0;
            instr_cnt_q <= '0;
        end
        else begin
            state_q <= state_n;
            trigger_q <= trigger_n;
            //instr_hs_q <= instr_hs_n;
            //data_hs_q <= data_hs_n;
            instr_cnt_q <= instr_cnt_n;
        end
    end

endmodule