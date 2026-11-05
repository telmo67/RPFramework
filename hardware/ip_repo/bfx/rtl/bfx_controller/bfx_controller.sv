`include "bfx_instr_if.sv"

module bfx_controller#(
    parameter type mi_read_req_t          = logic,
    parameter type mi_read_resp_t         = logic,
    parameter type mi_ar_chan_t           = logic,
    parameter type mi_r_chan_t            = logic,
    parameter type mi_write_req_t         = logic,
    parameter type mi_write_data_t        = logic,
    parameter type mi_write_resp_t        = logic,
    parameter type mi_aw_chan_t           = logic,
    parameter type mi_w_chan_t            = logic,
    parameter type mi_b_chan_t            = logic,
    parameter type ci_read_req_t          = logic,
    parameter type ci_read_resp_t         = logic,
    parameter type ci_write_req_t         = logic,
    parameter type ci_write_resp_t        = logic,
    parameter type ci_write_data_t        = logic,  
    parameter type snp_mon_req_t          = logic,
    parameter type snp_mon_resp_t         = logic,
    parameter type rf_r_regs_t            = logic,
    parameter type rf_w_regs_t            = logic,
    parameter type acaddr_t               = logic,
    parameter type addr_t                 = logic,
    parameter type cache_line_t           = logic,
    parameter type instr_t                = logic,
    parameter type resp_t                 = logic,
    parameter type resp_type_t            = logic,
    parameter type data_transfer_t        = logic,
    parameter type compl_t                = logic,
    parameter type len_t                  = logic,
    parameter type id_t                   = logic,    
    parameter int unsigned NUM_INSTR      = 11
) (
    input  logic             clk_i,
    input  logic             rst_ni,

    //********************** Instruction & Data Signals  ***********************
    // Input - Instruction
    output logic             instr_fifo_ready_o,
    input  logic             instr_fifo_valid_i,
    input  instr_t           instr_fifo_i,
    // Input - Data
    output logic             data_fifo_ready_o,
    input  logic             data_fifo_valid_i,
    input  data_transfer_t   data_fifo_i,
    // Output - Response
    input  logic             resp_fifo_ready_i,
    output logic             resp_fifo_valid_o,
    output resp_t            resp_fifo_o,

    //*************************** Memory Interface  ****************************
    // Output - Read Unit
    bfx_mi_ru_if.master     mi_ru_if,
    // Output - Write Unit
    bfx_mi_wu_if.master     mi_wu_if,

    //************************** Coherent Interface  ***************************
    // Output - Read Unit
    bfx_ci_ru_if.master     ci_ru_mif,

    // Output - Write Unit
    bfx_ci_wu_if.master     ci_wu_mif,  

    //************************* Snoop Monitor Interface  ***********************
    bfx_snp_mon_if.master   snp_mon_mif,

    //************************* Register File Interface  ***********************
    // Input - Read Registers (Register File)
    bfx_rf_if.slave         regs_if,

    // Debug signals
    output logic [1:0]      chn_snp_state_o,
    output logic [2:0]      ctrl_o,
    output logic [1:0]      ru_mux_sel,
    output logic [1:0]      wu_mux_sel,
    output logic [1:0]      su_mux_sel
);

    import isa_pkg::opcode_t;

    // Coherent Interfaces per Instruction
    // Read
    bfx_ci_ru_if    brr_ci_ru_if();
    bfx_ci_ru_if    cohrd_ci_ru_if();
    bfx_ci_ru_if    clean_ci_ru_if();
    bfx_ci_ru_if    make_ci_ru_if();
    // Write
    bfx_ci_wu_if    brr_ci_wu_if();
    bfx_ci_wu_if    cohwr_ci_wu_if();
    bfx_ci_wu_if    evict_ci_wu_if();
    // Snoop
    bfx_snp_mon_if  sniff_snp_mon_if();
    bfx_snp_mon_if  end_snp_mon_if();
    bfx_snp_mon_if  chn_snp_mon_if();

    typedef enum logic [2:0] {
        IDLE,
        FETCH_DATA,
        DECODE,
        WAIT,
        RESP
    } state_t;

    state_t state_q, state_n;

    instr_t instr_q, instr_n;
    data_transfer_t data_q, data_n;

    resp_t resp_q, resp_n; 

    // Array of Interfaces for uOp
    bfx_instr_if instr_if_arr[NUM_INSTR]();

    // Extraction signals per interface 
    //logic [NUM_INSTR-1:0] req_ready;
    //logic [NUM_INSTR-1:0] resp_valid;
    //logic [NUM_INSTR-1:0][1:0] resp_type;
    //logic [NUM_INSTR-1:0][1023:0] resp_data;
    //logic [NUM_INSTR-1:0] resp_error;
    //logic [NUM_INSTR-1:0][6:0] resp_id;

    logic req_ready[NUM_INSTR-1:0];
    logic resp_valid[NUM_INSTR-1:0];
    resp_type_t resp_type[NUM_INSTR-1:0];
    data_transfer_t resp_data[NUM_INSTR-1:0];
    logic resp_error[NUM_INSTR-1:0];
    id_t resp_id[NUM_INSTR-1:0];

    logic instr_needs_data;

    // Debug Signals
    assign ctrl_o = state_q;

    genvar i;
    generate 
        for (i = 0; i < NUM_INSTR; i++) begin
            assign instr_if_arr[i].req_valid  = (state_q == DECODE && instr_q.op == i);
            assign instr_if_arr[i].req_instr  = instr_q;
            assign instr_if_arr[i].req_data   = data_q;
            assign instr_if_arr[i].resp_ready = (state_q == WAIT && instr_q.op == i);
        end
    endgenerate 

    genvar j;
    generate
        for (j = 0; j < NUM_INSTR; j++) begin
            assign req_ready[j]  = instr_if_arr[j].req_ready;
            assign resp_valid[j] = instr_if_arr[j].resp_valid;
            assign resp_type[j]  = instr_if_arr[j].resp_info.resp_type;
            assign resp_data[j]  = instr_if_arr[j].resp_info.data;
            assign resp_error[j] = instr_if_arr[j].resp_info.error;
            assign resp_id[j]    = instr_if_arr[j].resp_info.id;
        end
    endgenerate

    assign instr_needs_data = (instr_fifo_i.op == isa_pkg::IssueMemWr || instr_fifo_i.op == isa_pkg::IssueCohWr);  

    // State Logic
    always_comb begin
        // Default Values
        instr_n = instr_q;
        data_n = data_q;
        resp_n = resp_q;
        instr_fifo_ready_o = 1'b0;
        data_fifo_ready_o = 1'b0; 
        resp_fifo_valid_o = 1'b0; 
        resp_fifo_o = '0;

        unique case (state_q)
            IDLE: begin
                instr_fifo_ready_o = 1'b1;
                instr_n = instr_fifo_i;
            end
            FETCH_DATA: begin
                // Fetch Data (Remove to improve performance)
                data_fifo_ready_o = 1'b1; 
                data_n = data_fifo_i;
            end
            DECODE: begin
                // Interface selection based on Opcode
            end
            WAIT: begin
                // Wait for response
                resp_n.resp_type = resp_type[instr_q.op];
                resp_n.data      = resp_data[instr_q.op];
                resp_n.error     = resp_error[instr_q.op];
                resp_n.id        = resp_id[instr_q.op]; 
            end
            RESP: begin
                resp_fifo_valid_o = 1'b1;
                resp_fifo_o = resp_q;
            end
            default: begin
                // Default Values
            end
        endcase 
    end          

    // State Transaction Logic
    always_comb begin
        state_n = state_q;

        unique case (state_q)
            IDLE: begin
                // Verify Queue availability
                if (instr_fifo_valid_i) begin
                    if (instr_needs_data) state_n = FETCH_DATA;
                    else state_n = DECODE;
                end
            end
            FETCH_DATA: begin
                if (data_fifo_valid_i) state_n = DECODE;
            end
            DECODE: begin
                // Request Handshake
                if (req_ready[instr_q.op]) state_n = WAIT;
            end
            WAIT: begin
                // Response Handshake
                if (resp_valid[instr_q.op]) state_n = RESP;
            end
            RESP: begin
                if (resp_fifo_ready_i) state_n = IDLE;
            end
            default: begin
                state_n = IDLE;
            end
        endcase 
    end 

    always_ff @(posedge clk_i or negedge rst_ni) begin
        if (!rst_ni) begin
            state_q <= IDLE;
            instr_q <= '0;
            data_q <= '0;
            resp_q <= '0;
        end
        else begin
            state_q <= state_n;
            instr_q <= instr_n;
            data_q <= data_n;
            resp_q <= resp_n;
        end
    end

    issueMemRd #(
        .instr_t(instr_t),
        .resp_t(resp_t),
        .resp_type_t(resp_type_t),
        .data_transfer_t(data_transfer_t)
    ) i_issueMemRd (
        .clk_i,
        .rst_ni,
        .instr_if(instr_if_arr[isa_pkg::IssueMemRd].slave),
        .mi_ru_if(mi_ru_if)
        //.state_o(memrd_state_o)
    );

    issueMemWr #(
        .instr_t(instr_t),
        .resp_t(resp_t),
        .resp_type_t(resp_type_t),
        .data_transfer_t(data_transfer_t),
        .compl_t(compl_t),
        .len_t(len_t)
    ) i_issueMemWr (
        .clk_i,
        .rst_ni,
        .instr_if(instr_if_arr[isa_pkg::IssueMemWr].slave),
        .mi_wu_if(mi_wu_if)
        //.state_o(memwr_state_o)
    );

    issueCohRd #(
        .instr_t(instr_t),
        .resp_t(resp_t),
        .data_transfer_t(data_transfer_t)
    ) i_issueCohRd (
        .clk_i,
        .rst_ni,
        .instr_if(instr_if_arr[isa_pkg::IssueCohRd].slave),
        .ci_ru_if(cohrd_ci_ru_if.master)
        //.state_o(cohrd_state_o)
    );

    issueCohWr #(
        .instr_t(instr_t),
        .resp_t(resp_t),
        .resp_type_t(resp_type_t),
        .data_transfer_t(data_transfer_t),
        .compl_t(compl_t),
        .len_t(len_t)
    ) i_issueCohWr (
        .clk_i,
        .rst_ni,
        .instr_if(instr_if_arr[isa_pkg::IssueCohWr].slave),    
        .ci_wu_if(cohwr_ci_wu_if.master)
        //.state_o(cohwr_state_o)
    );

    issueBrr #(
        .instr_t(instr_t),
        .resp_t(resp_t),
        .data_transfer_t(data_transfer_t)
    ) i_issueBrr (
        .clk_i,
        .rst_ni,
        .instr_if(instr_if_arr[isa_pkg::IssueBrr].slave),
        .ci_ru_if(brr_ci_ru_if.master),
        .ci_wu_if(brr_ci_wu_if.master)
        //.state_o(brr_state_o)
    );

    issueClean #(
        .instr_t(instr_t),
        .resp_t(resp_t),
        .resp_type_t(resp_type_t),
        .data_transfer_t(data_transfer_t)  
    ) i_issueClean (
        .clk_i,
        .rst_ni,
        .instr_if(instr_if_arr[isa_pkg::IssueCln].slave),    
        .ci_ru_if(clean_ci_ru_if.master)
        //.state_o(cln_state_o)
    );

    issueMake #(
        .instr_t(instr_t),
        .resp_t(resp_t),
        .resp_type_t(resp_type_t),
        .data_transfer_t(data_transfer_t)
    ) i_issueMake (
        .clk_i,
        .rst_ni,
        .instr_if(instr_if_arr[isa_pkg::IssueMake].slave),    
        .ci_ru_if(make_ci_ru_if.master)
        //.state_o(make_state_o)
    );

    issueEvict #(
        .instr_t(instr_t),
        .resp_t(resp_t),
        .data_transfer_t(data_transfer_t)
    ) i_issueEvict (
        .clk_i,
        .rst_ni,
        .instr_if(instr_if_arr[isa_pkg::IssueEvict].slave),    
        .ci_wu_if(evict_ci_wu_if.master)
        //.state_o(evict_state_o)
    );

    sniffSnp #(
        .instr_t(instr_t),
        .resp_t(resp_t),
        .snp_resp_t(snp_mon_resp_t)
    ) i_sniff_snoop (
        .clk_i,
        .rst_ni,
        .instr_if(instr_if_arr[isa_pkg::SniffSnp].slave),
        .snp_mon_if(sniff_snp_mon_if.master)
        //.state_o(sniff_snp_state_o)
    );

    endSniff #(
        .instr_t(instr_t),
        .resp_t(resp_t),
        .snp_resp_t(snp_mon_resp_t)
    ) i_end_sniff (
        .clk_i,
        .rst_ni,
        .instr_if(instr_if_arr[isa_pkg::EndSniff].slave),
        .snp_mon_if(end_snp_mon_if.master)
        //.state_o(end_snp_state_o)
    );

    chnSniff #(
        .instr_t(instr_t),
        .resp_t(resp_t),
        .snp_resp_t(snp_mon_resp_t)
    ) i_chn_sniff (
        .clk_i,
        .rst_ni,
        .instr_if(instr_if_arr[isa_pkg::ChnSniff].slave),
        .snp_mon_if(chn_snp_mon_if.master),
        .state_o(chn_snp_state_o)
    );

    ci_ctrl_arbiter #(
        .NUM_RD_IF(4),
        .ci_read_req_t(ci_read_req_t),
        .ci_read_resp_t(ci_read_resp_t),
        .NUM_WR_IF(3),
        .ci_write_req_t(ci_write_req_t),
        .ci_write_data_t(ci_write_data_t),
        .ci_write_resp_t(ci_write_resp_t),
        .NUM_SNP_IF(3),
        .ci_snoop_req_t(snp_mon_req_t),
        .ci_snoop_resp_t(snp_mon_resp_t)
    ) i_ci_ctrl_arbiter (
        .clk_i,
        .rst_ni,
        // Coherent Read Unit Interfaces
        .ci_ru_sif({make_ci_ru_if.slave, clean_ci_ru_if.slave, brr_ci_ru_if.slave, cohrd_ci_ru_if.slave}),
        .ci_ru_mif(ci_ru_mif),
        // Coherent Write Unit Interfaces
        .ci_wu_sif({evict_ci_wu_if.slave, brr_ci_wu_if.slave, cohwr_ci_wu_if.slave}),
        .ci_wu_mif(ci_wu_mif),
        // Coherent Snoop Unit Interfaces
        .ci_su_sif({chn_snp_mon_if.slave, end_snp_mon_if.slave, sniff_snp_mon_if.slave}),
        .ci_su_mif(snp_mon_mif),
        // debug signals
        .ru_mux_sel,
        .wu_mux_sel,
        .su_mux_sel
    );

endmodule
