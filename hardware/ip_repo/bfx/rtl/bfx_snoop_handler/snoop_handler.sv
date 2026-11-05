
module snoop_handler #(
    parameter type ci_read_req_t = logic,
    parameter type ci_read_resp_t = logic,
    parameter type ci_ac_req_t = logic,
    parameter type ci_cr_resp_t = logic,
    parameter type ci_cd_resp_t = logic,
    parameter type snp_resp_t = logic,
    parameter type snp_req_t = logic,
    parameter type rf_r_regs_t = logic
) ( 
    input  logic                clk_i,
    input  logic                rst_ni,

    //************************** Snoop Monitor ********************************
    bfx_snp_if.master       snp_ci_mif,
    
    //************************** CI ACE Snoop Unit  ****************************
    bfx_ci_su_if.master     mif_su,             
    
    //*************************** CI ACE Read Unit *****************************
    bfx_ci_ru_if.master     mif_ru,

    // Signal to block coherent requests during snoop response phases
    output logic        busy_o

    // Debug Signals
    //output logic [2:0]      ctrl_state_o,
    //output logic [1:0]      reply_state_o,
    //output logic [3:0]      dvm_state_o
);
    // Reply Request
    logic       reply_req_ready;
    logic       reply_req_valid;
    snp_resp_t  reply_req;
    // Reply Resp
    logic       reply_resp_ready;
    logic       reply_resp_valid;

    // DVM Request
    logic        dvm_req_ready;
    logic        dvm_req_valid;
    ci_ac_req_t  dvm_req;
    // DVM Resp
    logic        dvm_resp_ready;
    logic        dvm_resp_valid;

    // Reply Request
    logic        reply_cr_resp_ready;
    logic        reply_cr_resp_valid;
    ci_cr_resp_t reply_cr_resp;
    // Reply Request
    logic        dvm_cr_resp_ready;
    logic        dvm_cr_resp_valid;
    ci_cr_resp_t dvm_cr_resp;

    logic        dvm;

    assign mif_ru.read_req.if_id = bfx_ci_pkg::BFX_SNOOP_HANDLER_ID;

    // Controller
    // in: AC Request
    // out: Reply Request, DVM Request
    snoop_handler_controller #(
        .ci_ac_req_t(ci_ac_req_t),
        .snp_resp_t(snp_resp_t),
        .snp_req_t(snp_req_t)
    ) i_snoop_handler_controller (
        .clk_i,
        .rst_ni,

        // Input Channel - AC Request
        .ac_req_ready_o     (mif_su.ac_req_ready),
        .ac_req_valid_i     (mif_su.ac_req_valid),
        .ac_req_i           (mif_su.ac_req),

        // Output - Snoop Request
        .snp_req_ready_i    (snp_ci_mif.snp_req_ready),
        .snp_req_valid_o    (snp_ci_mif.snp_req_valid),
        .snp_req_o          (snp_ci_mif.snp_req),
        // Input - Snoop Response
        .snp_resp_ready_o   (snp_ci_mif.snp_resp_ready),
        .snp_resp_valid_i   (snp_ci_mif.snp_resp_valid),
        .snp_resp_i         (snp_ci_mif.snp_resp),

        // Output Channel - Reply Request
        .reply_req_ready_i  (reply_req_ready),
        .reply_req_valid_o  (reply_req_valid),
        .reply_req_o        (reply_req),
        // Input Channel - Reply Resp
        .reply_resp_ready_o (reply_resp_ready),
        .reply_resp_valid_i (reply_resp_valid),

        // Output Channel - DVM Request
        .dvm_req_ready_i    (dvm_req_ready),
        .dvm_req_valid_o    (dvm_req_valid),
        .dvm_req_o          (dvm_req),
        // Input Channel - DVM Resp
        .dvm_resp_ready_o   (dvm_resp_ready),
        .dvm_resp_valid_i   (dvm_resp_valid),

        // Sideband Signals
        .dvm_o              (dvm),

        .busy_o             (busy_o)

        // Debug Signals
        //.state_o            (ctrl_state_o)
    );

    // Snoop Reply -> Fake Hit & Miss
    // In: Reply Req 
    // Out: Reply Resp
    snoop_handler_reply #(
        .ci_cr_resp_t(ci_cr_resp_t),
        .ci_cd_resp_t(ci_cd_resp_t),
        .snp_resp_t(snp_resp_t)
    ) i_snoop_handler_reply (
        .clk_i, 
        .rst_ni, 

        // Input Channel - Reply Request
        .reply_req_ready_o  (reply_req_ready),
        .reply_req_valid_i  (reply_req_valid),
        .reply_req_i        (reply_req), 
        // Output Channel - Reply Resp
        .reply_resp_ready_i (reply_resp_ready),
        .reply_resp_valid_o (reply_resp_valid),

        // Output Channel - CR Channel
        .cr_resp_ready_i    (reply_cr_resp_ready),
        .cr_resp_valid_o    (reply_cr_resp_valid),
        .cr_resp_o          (reply_cr_resp),
        // Output Channel - CD Channel
        .cd_resp_ready_i    (mif_su.cd_resp_ready),
        .cd_resp_valid_o    (mif_su.cd_resp_valid),
        .cd_resp_o          (mif_su.cd_resp)

        // Debug Signals
        //.state_o            (reply_state_o)
    );

    // DVM
    // In: DVM Request, R Response
    // Out: DVM Response, AR Request
    snoop_handler_dvm #(
        .ci_ac_req_t(ci_ac_req_t),
        .ci_read_req_t(ci_read_req_t),
        .ci_read_resp_t(ci_read_resp_t),
        .ci_cr_resp_t(ci_cr_resp_t)
    ) i_snoop_handler_dvm (
        .clk_i,
        .rst_ni,

        // Input Channel - DVM Request
        .dvm_req_ready_o    (dvm_req_ready),
        .dvm_req_valid_i    (dvm_req_valid),
        .dvm_req_i          (dvm_req),
        // Input Channel - DVM Resp
        .dvm_resp_ready_i   (dvm_resp_ready),
        .dvm_resp_valid_o   (dvm_resp_valid),

        // Output Channel - Read Request
        .read_req_ready_i   (mif_ru.read_req_ready),
        .read_req_valid_o   (mif_ru.read_req_valid),
        .read_req_o         (mif_ru.read_req),
        // Input Channel - Read Response 
        .read_resp_ready_o  (mif_ru.read_resp_ready),
        .read_resp_valid_i  (mif_ru.read_resp_valid),
        .read_resp_i        (mif_ru.read_resp),

        // Output Channel - CR Channel
        .cr_resp_ready_i    (dvm_cr_resp_ready),
        .cr_resp_valid_o    (dvm_cr_resp_valid),
        .cr_resp_o          (dvm_cr_resp)
        // No CD Response, becasue the DVM does not send CDDATA

        // Debug Signals
        //.state_o            (dvm_state_o)
    );

    // Snoop Response Mux -> Used to arbitrate between CR resp from DVM and Snoop Reply
    // 1 MUX for the cr response, cd response, does not need to be a mux, because
    // at leat for now, the CD on DVM is always 0.
    stream_mux #(
        .DATA_T ( ci_cr_resp_t ),
        .N_INP  ( 2)
    ) i_stream_mux_snp(
        .inp_ready_o ( {dvm_cr_resp_ready, reply_cr_resp_ready} ),
        .inp_valid_i ( {dvm_cr_resp_valid, reply_cr_resp_valid} ),
        .inp_data_i  ( {dvm_cr_resp,       reply_cr_resp} ),
        .inp_sel_i   ( dvm ), // select, normal snoop if 0, dvm if 1
        .oup_ready_i ( mif_su.cr_resp_ready  ),
        .oup_valid_o ( mif_su.cr_resp_valid  ),
        .oup_data_o  ( mif_su.cr_resp        )
    );

    // [TOP-LEVEL] Arbiter ACE AR & R req 
    // arbitration between the Snoop Handler and the BFX Controller (give prio to Snoop Handler)

endmodule
