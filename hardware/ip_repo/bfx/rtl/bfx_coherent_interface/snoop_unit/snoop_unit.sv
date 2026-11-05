
module snoop_unit #(
    parameter type ci_ac_req_t = logic,
    parameter type ci_cd_resp_t = logic,
    parameter type ci_cr_resp_t = logic,
    parameter type ci_ac_chan_t = logic,
    parameter type ci_cr_chan_t = logic,
    parameter type ci_cd_chan_t = logic
) (
    input   logic               clk_i,
    input   logic               rst_ni,
    // AC Channel --------------------------------------------------------------
    // Input Channel - AXI AC channel
    output logic            slv_ac_ready_o,
    input  logic            slv_ac_valid_i,
    input  ci_ac_chan_t     slv_ac_chan_i,
    // Output - AC Req
    input  logic            ac_req_ready_i,
    output logic            ac_req_valid_o,
    output ci_ac_req_t      ac_req_o,
    
    // CR Channel ---------------------------------------------------------------
    // Input - CR resp
    output logic            cr_resp_ready_o,
    input  logic            cr_resp_valid_i,
    input  ci_cr_resp_t     cr_resp_i,
    // Output Channel - AXI CR channel
    input  logic            mst_cr_ready_i,
    output logic            mst_cr_valid_o,
    output ci_cr_chan_t     mst_cr_chan_o,

    // CD Channel ---------------------------------------------------------------
    // Input - CD Resp
    output logic            cd_resp_ready_o,
    input  logic            cd_resp_valid_i,
    input  ci_cd_resp_t     cd_resp_i,
    // Output Channel - AXI CD channel
    input  logic            mst_cd_ready_i,
    output logic            mst_cd_valid_o,
    output ci_cd_chan_t     mst_cd_chan_o,

    // debug signals
    output logic [1:0]      ac_state_o,
    output logic [1:0]      cr_state_o,
    output logic [1:0]      cd_state_o
);
    ac_chan #(
        .ci_ac_chan_t(ci_ac_chan_t),
        .ci_ac_req_t(ci_ac_req_t)
    ) i_ac_chan (
        .clk_i              ( clk_i             ),
        .rst_ni             ( rst_ni            ),
        // Input Channel - AXI AC channel
        .slv_ac_ready_o     ( slv_ac_ready_o    ),
        .slv_ac_valid_i     ( slv_ac_valid_i    ),
        .slv_ac_chan_i      ( slv_ac_chan_i     ),
        // Output - AC Req
        .ac_req_ready_i     ( ac_req_ready_i    ),
        .ac_req_valid_o     ( ac_req_valid_o    ),
        .ac_req_o           ( ac_req_o          ),
        // debug signals
        .state_o            ( ac_state_o       )
    );
    
    cr_chan #(
        .ci_cr_resp_t(ci_cr_resp_t),
        .ci_cr_chan_t(ci_cr_chan_t)
    ) i_cr_chan (
        .clk_i              ( clk_i             ),
        .rst_ni             ( rst_ni            ),
        // Input - CR resp
        .cr_resp_ready_o    ( cr_resp_ready_o   ),
        .cr_resp_valid_i    ( cr_resp_valid_i   ),
        .cr_resp_i          ( cr_resp_i         ),
        // Output Channel - AXI CR channel
        .mst_cr_ready_i     ( mst_cr_ready_i    ),
        .mst_cr_valid_o     ( mst_cr_valid_o    ),
        .mst_cr_chan_o      ( mst_cr_chan_o     ),
        // debug signals
        .state_o            ( cr_state_o       )
    );
    
    cd_chan #(
        .ci_cd_resp_t(ci_cd_resp_t),
        .ci_cd_chan_t(ci_cd_chan_t)
    ) i_cd_chan (
        .clk_i              ( clk_i             ),
        .rst_ni             ( rst_ni            ),
        // Input - CD Resp
        .cd_resp_ready_o    ( cd_resp_ready_o   ),
        .cd_resp_valid_i    ( cd_resp_valid_i   ),
        .cd_resp_i          ( cd_resp_i         ),
        // Output Channel - AXI CD channel
        .mst_cd_ready_i     ( mst_cd_ready_i    ),
        .mst_cd_valid_o     ( mst_cd_valid_o    ),
        .mst_cd_chan_o      ( mst_cd_chan_o     ),
        // debug signals
        .state_o            ( cd_state_o       )
    );


endmodule
