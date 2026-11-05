
module ci_arbiter #(
    parameter type ci_read_req_t = logic
) ( 
    input  logic        clk_i,
    input  logic        rst_ni,
    //*************************** CI ACE Read Unit *****************************
    // Input Channel - slave read unit interface 1
    bfx_ci_ru_if.slave  sif_ru_1,
    // Input Channel - slave read interface 2
    bfx_ci_ru_if.slave  sif_ru_2,
    // Output Channel - master read interface
    bfx_ci_ru_if.master mif_ru,

    //*************************** CI ACE Write Unit ************************
    // Input Channel - slave write unit interface 1
    bfx_ci_wu_if.slave  sif_wu_1,
    // Output Channel - master write unit interface
    bfx_ci_wu_if.master mif_wu,

    //*************************** CI ACE Snoop Unit ************************
    // Input Channel - slave snoop unit interface 1
    bfx_ci_su_if.slave  sif_su_1,
    // Output Channel - master snoop unit interface
    bfx_ci_su_if.master mif_su,

    // debug signals
    output logic [1:0]      arbiter_ru_state_o,
    output logic            arbiter_ru_sel_o    
    //output logic [1:0]      arbiter_wu_state_o,
    //output logic [1:0]      arbiter_su_state_o
);
    //*************************** CI ACE Read Unit Arbiter *****************************
    ci_arbiter_ru #(
        .ci_read_req_t(ci_read_req_t)
    ) i_ci_arbiter_ru (
        .clk_i,
        .rst_ni,
        .sif_ru_1,
        .sif_ru_2,
        .mif_ru,
        .state_o (arbiter_ru_state_o),
        .sel_o (arbiter_ru_sel_o)
    );

    //*************************** CI ACE Write Unit Arbiter *****************************
    assign mif_wu.write_req_valid    = sif_wu_1.write_req_valid;
    assign sif_wu_1.write_req_ready  = mif_wu.write_req_ready;
    assign mif_wu.write_req          = sif_wu_1.write_req;

    assign sif_wu_1.write_data_ready = mif_wu.write_data_ready;
    assign mif_wu.write_data_valid   = sif_wu_1.write_data_valid;
    assign mif_wu.write_data         = sif_wu_1.write_data;

    assign mif_wu.write_resp_ready   = sif_wu_1.write_resp_ready; 
    assign sif_wu_1.write_resp_valid = mif_wu.write_resp_valid; 
    assign sif_wu_1.write_resp       = mif_wu.write_resp; 

    //*************************** CI ACE Snoop Unit Arbiter *****************************
    assign mif_su.ac_req_ready       = sif_su_1.ac_req_ready;
    assign sif_su_1.ac_req_valid     = mif_su.ac_req_valid;
    assign sif_su_1.ac_req           = mif_su.ac_req;

    assign sif_su_1.cr_resp_ready    = mif_su.cr_resp_ready; 
    assign mif_su.cr_resp_valid      = sif_su_1.cr_resp_valid; 
    assign mif_su.cr_resp            = sif_su_1.cr_resp;

    assign sif_su_1.cd_resp_ready    = mif_su.cd_resp_ready;
    assign mif_su.cd_resp_valid      = sif_su_1.cd_resp_valid;
    assign mif_su.cd_resp            = sif_su_1.cd_resp;

endmodule
