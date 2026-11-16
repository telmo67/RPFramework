module ci_ctrl_arbiter #(
    parameter int unsigned  NUM_RD_IF = 4,
    parameter type          ci_read_req_t,
    parameter type          ci_read_resp_t,
    parameter int unsigned  NUM_WR_IF = 3,
    parameter type          ci_write_req_t, 
    parameter type          ci_write_data_t,
    parameter type          ci_write_resp_t,
    parameter int unsigned  NUM_SNP_IF = 2,
    parameter type          ci_snoop_req_t,
    parameter type          ci_snoop_resp_t
) (
    input  logic             clk_i,
    input  logic             rst_ni,

    // Coherent Read Unit Interfaces
    rpf_ci_ru_if.slave      ci_ru_sif[NUM_RD_IF],

    rpf_ci_ru_if.master     ci_ru_mif,

    // Coherent Write Unit Interfaces
    rpf_ci_wu_if.slave      ci_wu_sif[NUM_WR_IF],

    rpf_ci_wu_if.master     ci_wu_mif,

    // Coherent Snoop Unit Interfaces
    rpf_snp_mon_if.slave    ci_su_sif[NUM_SNP_IF],

    rpf_snp_mon_if.master   ci_su_mif
);

    // *********** Coherent Read Unit Interface Arbiter *********** //
    ci_ctrl_arbiter_ru #(
        .NUM_IF(NUM_RD_IF),
        .ci_read_req_t(ci_read_req_t),
        .ci_read_resp_t(ci_read_resp_t)
    ) i_ci_ctrl_arbiter_ru (
        .clk_i,
        .rst_ni,
        .ci_ru_sif,
        .ci_ru_mif
    );

    // *********** Coherent Write Unit Interface Arbiter *********** //
    ci_ctrl_arbiter_wu #(
        .NUM_IF(NUM_WR_IF),
        .ci_write_req_t(ci_write_req_t),
        .ci_write_data_t(ci_write_data_t),
        .ci_write_resp_t(ci_write_resp_t)
    ) i_ci_ctrl_arbiter_wu (
        .clk_i,
        .rst_ni,
        .ci_wu_sif,
        .ci_wu_mif
    );

    // *********** Coherent Snoop Unit Interface Arbiter *********** //
    ci_ctrl_arbiter_su #(
        .NUM_IF(NUM_SNP_IF),
        .ci_snoop_req_t(ci_snoop_req_t),
        .ci_snoop_resp_t(ci_snoop_resp_t)
    ) i_ci_ctrl_arbiter_su (
        .clk_i,
        .rst_ni,
        .ci_su_sif,
        .ci_su_mif
    );

endmodule
