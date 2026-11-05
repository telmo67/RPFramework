module bfx_controller_test#(
    parameter type mi_read_req_t = logic,
    parameter type mi_read_resp_t = logic,
    parameter type mi_ar_chan_t = logic,
    parameter type mi_r_chan_t = logic,
    parameter type mi_write_req_t = logic,
    parameter type mi_write_data_t = logic,
    parameter type mi_write_resp_t = logic,
    parameter type mi_aw_chan_t = logic,
    parameter type mi_w_chan_t = logic,
    parameter type mi_b_chan_t = logic,
    parameter type ci_read_req_t = logic,
    parameter type ci_read_resp_t = logic, 
    parameter type snp_req_t = logic, 
    parameter type snp_resp_t = logic, 
    parameter type rf_r_regs_t = logic, 
    parameter type rf_w_regs_t = logic, 
    parameter type acaddr_t = logic,
    parameter type addr_t = logic,
    parameter type cache_line_t = logic
) (
    input  logic             clk_i,
    input  logic             rst_ni,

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

    //************************* Snoop Handler Interface  ***********************
    // Input - Snoop Request
    output logic            snp_req_ready_o,
    input  logic            snp_req_valid_i,
    input  snp_req_t        snp_req_i,
    // Output - Snoop Response
    input  logic            snp_resp_ready_i,
    output logic            snp_resp_valid_o,
    output snp_resp_t       snp_resp_o,

    //************************* Register File Interface  ***********************
    // Input - Read Registers (Register File)
    bfx_rf_if.slave         regs_if,

    // Debug signals
    logic [2:0]             state_red_o,
    logic [2:0]             state_cnt_o
);

    logic trigger;
    assign trigger = regs_if.ro_control_EN && snp_req_ready_o && snp_req_valid_i;


    redirect #(
        .mi_read_req_t      ( bfx_mi_pkg::mi_read_req_t     ),
        .mi_read_resp_t     ( bfx_mi_pkg::mi_read_resp_t    ),
        .mi_ar_chan_t       ( bfx_mi_pkg::mi_ar_chan_t      ),
        .mi_r_chan_t        ( bfx_mi_pkg::mi_r_chan_t       ),
        .mi_write_req_t     ( bfx_mi_pkg::mi_write_req_t    ),
        .mi_write_data_t    ( bfx_mi_pkg::mi_write_data_t   ),
        .mi_write_resp_t    ( bfx_mi_pkg::mi_write_resp_t   ),
        .mi_aw_chan_t       ( bfx_mi_pkg::mi_aw_chan_t      ),
        .mi_w_chan_t        ( bfx_mi_pkg::mi_w_chan_t       ),
        .mi_b_chan_t        ( bfx_mi_pkg::mi_b_chan_t       ),
        .ci_read_req_t      ( bfx_ci_pkg::ci_read_req_t     ),
        .ci_read_resp_t     ( bfx_ci_pkg::ci_read_resp_t    ),
        .snp_req_t          ( bfx_snp_pkg::snp_req_t        ),
        .snp_resp_t         ( bfx_snp_pkg::snp_resp_t       ),
        .acaddr_t           ( bfx_ci_pkg::acaddr_t          ),
        .addr_t             ( bfx_mi_pkg::addr_t            ),
        .cache_line_t       ( bfx_pkg::cache_line_t         )
    ) i_redirect (
        .clk_i,
        .rst_ni,

        .trigger_i(trigger),
        //.write_ready_i(write_ready),

        .snp_req_ready_o,
        .snp_req_i,

        .snp_resp_ready_i,
        .snp_resp_valid_o,
        .snp_resp_o,

        .mi_ru_if,

        .state_o(state_red_o)
    ); 

    write_count #(
        .mi_read_req_t      ( bfx_mi_pkg::mi_read_req_t     ),
        .mi_read_resp_t     ( bfx_mi_pkg::mi_read_resp_t    ),
        .mi_ar_chan_t       ( bfx_mi_pkg::mi_ar_chan_t      ),
        .mi_r_chan_t        ( bfx_mi_pkg::mi_r_chan_t       ),
        .mi_write_req_t     ( bfx_mi_pkg::mi_write_req_t    ),
        .mi_write_data_t    ( bfx_mi_pkg::mi_write_data_t   ),
        .mi_write_resp_t    ( bfx_mi_pkg::mi_write_resp_t   ),
        .mi_aw_chan_t       ( bfx_mi_pkg::mi_aw_chan_t      ),
        .mi_w_chan_t        ( bfx_mi_pkg::mi_w_chan_t       ),
        .mi_b_chan_t        ( bfx_mi_pkg::mi_b_chan_t       ),
        .ci_read_req_t      ( bfx_ci_pkg::ci_read_req_t     ),
        .ci_read_resp_t     ( bfx_ci_pkg::ci_read_resp_t    ),
        .snp_req_t          ( bfx_snp_pkg::snp_req_t        ),
        .snp_resp_t         ( bfx_snp_pkg::snp_resp_t       ),
        .acaddr_t           ( bfx_ci_pkg::acaddr_t          ),
        .addr_t             ( bfx_mi_pkg::addr_t            ),
        .cache_line_t       ( bfx_pkg::cache_line_t         )
    ) i_write_count (
        .clk_i,
        .rst_ni,

        .trigger_i(trigger),
        //.write_ready_o(write_ready),

        .ci_wu_if(ci_wu_mif),

        .state_o(state_cnt_o)
    );
      

endmodule
