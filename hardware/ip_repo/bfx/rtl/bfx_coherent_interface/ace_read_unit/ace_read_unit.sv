
module ace_read_unit #(
    parameter type ci_read_req_t = logic,
    parameter type ci_read_resp_t = logic,
    parameter type ci_ar_chan_t = logic,
    parameter type ci_r_chan_t = logic
) (
    input  logic            clk_i,
    input  logic            rst_ni,
    // Input Channel - Read Request
    output logic            read_req_ready_o,
    input  logic            read_req_valid_i,
    input  ci_read_req_t    read_req_i,
    // Output Channel - Read Response (Including Data)
    input  logic            read_resp_ready_i,
    output logic            read_resp_valid_o,
    output ci_read_resp_t   read_resp_o,
    // Output Channel - AXI AR channel
    input  logic            mst_ar_ready_i,
    output logic            mst_ar_valid_o,
    output ci_ar_chan_t     mst_ar_chan_o,
    // Input Channel - AXI R channel
    output logic            slv_r_ready_o,
    input  logic            slv_r_valid_i,
    output logic            slv_r_rack_o,
    input  ci_r_chan_t      slv_r_chan_i,

    // debug signals
    output logic [1:0]      ar_state_o,
    output logic [1:0]      r_state_o

);

    // AR channel:
    ace_ar_chan #(
        .ci_read_req_t ( ci_read_req_t    ),
        .ci_ar_chan_t    ( ci_ar_chan_t       )
    ) i_ace_ar_chan (
        .clk_i              ( clk_i             ),
        .rst_ni             ( rst_ni            ),
        // Input Channel - Read Request
        .read_req_ready_o   ( read_req_ready_o  ),
        .read_req_valid_i   ( read_req_valid_i  ),
        .read_req_i         ( read_req_i        ),
        // Output Channel - AXI AR channel
        .mst_ar_ready_i     ( mst_ar_ready_i    ),
        .mst_ar_valid_o     ( mst_ar_valid_o    ),
        .mst_ar_chan_o      ( mst_ar_chan_o     ),
        // debug signals
        .state_o            ( ar_state_o       )
    );

    // R channel
    ace_r_chan #(
        .ci_read_resp_t ( ci_read_resp_t  ),
        .ci_r_chan_t    ( ci_r_chan_t     )
    ) i_ace_r_chan (
        .clk_i              ( clk_i             ),
        .rst_ni             ( rst_ni            ),
        // Input Channel - AXI R Channel  
        .slv_r_ready_o      ( slv_r_ready_o     ),
        .slv_r_valid_i      ( slv_r_valid_i     ),
        .slv_r_rack_o       ( slv_r_rack_o      ),
        .slv_r_chan_i       ( slv_r_chan_i      ),
         // Output Channel - Read Response (Including Data)
        .read_resp_ready_i  ( read_resp_ready_i ),
        .read_resp_valid_o  ( read_resp_valid_o ),
        .read_resp_o        ( read_resp_o       ),
        // debug signals
        .state_o            ( r_state_o        )
    );

endmodule
