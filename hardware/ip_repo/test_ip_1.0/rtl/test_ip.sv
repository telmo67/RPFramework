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
    input logic                                         snp_usr_req_valid_i, 
    output  logic                                       snp_usr_req_ready_o,
    input logic                                [54 : 0] snp_usr_req_i,             
    // Response
    output  logic                                       snp_usr_resp_valid_o, 
    input logic                                         snp_usr_resp_ready_i,
    output  logic                             [523 : 0] snp_usr_resp_o,

    // Debug Signals
    output logic                                        resp_state_o

);

    typedef enum logic {
        REQ,
        RESP
    } resp_state_t;

    typedef enum logic [1:0] {
        IDLE,
        PUSH,
        POP,
        WAIT
    } state_t;

    state_t state_q, state_n;

    resp_state_t resp_state_q, resp_state_n;

    // Just to test
    localparam logic [63:0]     COHWR_INSTRUCTION_DEF     = {4'b0011, 3'b010, 3'b011, 44'h00040000000, 3'h6, 7'h00};
    localparam logic [63:0]     BRR_INSTRUCTION_DEF       = {4'b0100, 3'b000, 3'b011, 44'h00000000000, 3'h0, 7'h00};
    localparam logic [63:0]     COHRD_INSTRUCTION_DEF     = {4'b0010, 3'b001, 3'b011, 44'h00040000000, 3'h6, 7'h00};
    localparam logic [63:0]     SNIFF_SNP_INSTRUCTION_DEF = {4'b1000, 3'b000, 3'b001, 44'h00040000000, 3'h0, 7'h00};
    localparam logic [63:0]     END_SNIFF_INSTRUCTION_DEF = {4'b1001, 3'b000, 3'b000, 44'h00040000000, 3'h0, 7'h00};
    localparam logic [63:0]     CHN_SNIFF_INSTRUCTION_DEF = {4'b1010, 3'b000, 3'b000, 44'h00040000000, 3'h0, 7'h00};
    localparam logic [1023:0]   DATA_DEF                  = '1;

    localparam logic [511:0]    CACHE_LINE_DEF            = '1;

    logic trigger_q, trigger_n;

    logic trigger_re;

    logic [1:0] instr_cnt_q, instr_cnt_n;

    logic [6:0] id_q, id_n;

    logic [54 : 0] snp_usr_req_q, snp_usr_req_n;

    assign resp_state_o = resp_state_q;

    //logic instr_hs_q, instr_hs_n;
    //logic data_hs_q, data_hs_n;

    // Snoop Resp Logic
    always_comb begin
        resp_state_n = resp_state_q;

        snp_usr_req_ready_o = 1'b0;
        snp_usr_resp_valid_o = 1'b0;
        snp_usr_resp_o = '0;

        snp_usr_req_n = snp_usr_req_q;

        unique case(resp_state_q)
            REQ: begin
                snp_usr_req_ready_o = 1'b1;
                snp_usr_req_n = snp_usr_req_i;
                if (snp_usr_req_valid_i) resp_state_n = RESP;
            end
            RESP: begin
                snp_usr_resp_valid_o = 1'b1;
                if (snp_usr_req_q[54:48] == id_q) begin
                    snp_usr_resp_o[523:517] = id_q;
                    snp_usr_resp_o[516:512] = 5'b00001;
                    snp_usr_resp_o[511:0]   = CACHE_LINE_DEF;
                end
                else begin
                    snp_usr_resp_o[523:517] = snp_usr_req_q[54:48];
                    snp_usr_resp_o[516:512] = 5'b00000;
                    snp_usr_resp_o[511:0]   = '0;
                end

                if (snp_usr_resp_ready_i) resp_state_n = REQ;
            end
        endcase
    end

    // State Logic
    always_comb begin

        instr_valid_o = 1'b0;
        instr_o = '0;
        data_valid_o = 1'b0;
        data_o = '0;
        resp_ready_o = 1'b0;

        trigger_n = trigger_i;
        trigger_re = 1'b0;

        id_n = id_q;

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
                        instr_o = SNIFF_SNP_INSTRUCTION_DEF;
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
                if (resp_i[1033:1032] == 2'h3) begin
                    id_n = resp_i[6:0];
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
            resp_state_q <= REQ;
            trigger_q <= 1'b0;
            //instr_hs_q <= 1'b0;
            //data_hs_q <= 1'b0;
            instr_cnt_q <= '0;
            id_q <= '0;
            snp_usr_req_q <= '0;
        end
        else begin
            state_q <= state_n;
            resp_state_q <= resp_state_n;
            trigger_q <= trigger_n;
            //instr_hs_q <= instr_hs_n;
            //data_hs_q <= data_hs_n;
            instr_cnt_q <= instr_cnt_n;
            id_q <= id_n;
            snp_usr_req_q <= snp_usr_req_n;
        end
    end

endmodule