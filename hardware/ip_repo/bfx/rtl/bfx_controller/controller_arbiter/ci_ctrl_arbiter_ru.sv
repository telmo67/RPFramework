module ci_ctrl_arbiter_ru #(
    parameter type ci_read_req_t  = logic,
    parameter type ci_read_resp_t = logic,
    parameter int unsigned NUM_IF = 2
) (
    input  logic             clk_i,
    input  logic             rst_ni,

    // Coherent Read Unit Slave Interfaces
    bfx_ci_ru_if.slave      ci_ru_sif[NUM_IF],

    // Coherent Read Unit Master Interface
    bfx_ci_ru_if.master     ci_ru_mif,

    // debug signals
    output logic [1:0]      sel_o
);

    logic [NUM_IF-1:0] req_valid;
    logic [NUM_IF-1:0] req_ready;
    ci_read_req_t [NUM_IF-1:0] req_data; 

    logic [NUM_IF-1:0] resp_valid;
    logic [NUM_IF-1:0] resp_ready;

    logic [$clog2(NUM_IF)-1:0] sel_q, sel_n;

    assign sel_o = sel_q;

    genvar i;
    generate
        for (i=0; i<NUM_IF; i++) begin
            // Request
            assign req_valid[i] = ci_ru_sif[i].read_req_valid;
            assign ci_ru_sif[i].read_req_ready = req_ready[i];
            assign req_data[i] = ci_ru_sif[i].read_req;
            // Response
            assign resp_ready[i] = ci_ru_sif[i].read_resp_ready;
            assign ci_ru_sif[i].read_resp_valid = resp_valid[i];
            assign ci_ru_sif[i].read_resp = ci_ru_mif.read_resp;
        end
    endgenerate

    stream_arbiter #(
        .DATA_T(ci_read_req_t),
        .N_INP(NUM_IF)
    ) i_arb_ci_ru (
        .clk_i,
        .rst_ni,

        // Inputs to Mux
        .inp_ready_o    (req_ready),
        .inp_valid_i    (req_valid),
        .inp_data_i     (req_data),

        // Output Muxed
        .oup_ready_i    (ci_ru_mif.read_req_ready), 
        .oup_valid_o    (ci_ru_mif.read_req_valid),
        .oup_data_o     (ci_ru_mif.read_req)
    );

    stream_demux #(
        .N_OUP  (NUM_IF)
    ) i_demux_ci_ru (
        .inp_ready_o (ci_ru_mif.read_resp_ready),
        .inp_valid_i (ci_ru_mif.read_resp_valid),
        .oup_sel_i   (sel_q),
        .oup_ready_i (resp_ready),
        .oup_valid_o (resp_valid)
    );

    always_comb begin
        sel_n = sel_q;

        for (int i=0; i<NUM_IF; i++) begin
            if (req_valid[i] && req_ready[i]) begin
                sel_n = i;
            end
        end
    end

    always_ff @(posedge clk_i or negedge rst_ni) begin
        if (!rst_ni) begin
            sel_q <= 1'b0;
        end
        else begin
            sel_q <= sel_n;
        end
    end

endmodule