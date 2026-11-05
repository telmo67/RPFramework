
module coherent_interface #(
    parameter type ci_read_req_t = logic,
    parameter type ci_read_resp_t = logic,
    parameter type ci_write_req_t = logic,
    parameter type ci_write_data_t = logic,
    parameter type ci_write_resp_t = logic,
    parameter type ci_ar_chan_t = logic,
    parameter type ci_r_chan_t = logic,
    parameter type ci_aw_chan_t = logic,
    parameter type ci_w_chan_t = logic,
    parameter type ci_b_chan_t = logic,
    parameter type ci_ac_chan_t = logic,
    parameter type ci_cr_chan_t = logic,
    parameter type ci_cd_chan_t = logic,
    parameter type ci_ac_req_t = logic,
    parameter type ci_cr_resp_t = logic,
    parameter type ci_cd_resp_t = logic
) ( 
    input  logic                clk_i,
    input  logic                rst_ni,
    //******************************** Read Unit *******************************
    // Slave Interface - Read Request and Response
    bfx_ci_ru_if.slave  sif_ru,
    //******************************** Write Unit ******************************
    // Slave Interface - Write Request, Data and Response
    bfx_ci_wu_if.slave  sif_wu,

    //******************************** Snoop Unit ******************************
    // Slave Interface - Snoop Request, Data and Response
    bfx_ci_su_if.slave  sif_su,

    //******************************** ACE Out *********************************
    bfx_ace_if.master       mif,

    // debug signals
    output logic [1:0]      ar_state_o,
    output logic [1:0]      r_state_o,
    output logic [1:0]      aw_state_o,
    output logic [1:0]      w_state_o,
    output logic [1:0]      b_state_o,
    output logic [1:0]      ac_state_o,
    output logic [1:0]      cr_state_o,
    output logic [1:0]      cd_state_o

);

    ace_read_unit #(
        .ci_read_req_t(ci_read_req_t),
        .ci_read_resp_t(ci_read_resp_t),
        .ci_ar_chan_t(ci_ar_chan_t),
        .ci_r_chan_t(ci_r_chan_t)
    ) i_ace_read_unit (
        .clk_i,
        .rst_ni,

        // Input Channel - Read Request
        .read_req_ready_o   ( sif_ru.read_req_ready ),
        .read_req_valid_i   ( sif_ru.read_req_valid ),
        .read_req_i         ( sif_ru.read_req       ),
        // Output Channel - AXI AR channel
        .mst_ar_ready_i     ( mif.ar_ready          ),
        .mst_ar_valid_o     ( mif.ar_valid          ),
        .mst_ar_chan_o      ( mif.ar_chan           ),

        // Output Channel - Read Response (Including Data)
        .read_resp_ready_i  ( sif_ru.read_resp_ready),
        .read_resp_valid_o  ( sif_ru.read_resp_valid),
        .read_resp_o        ( sif_ru.read_resp      ),
        // Input Channel - AXI R channel
        .slv_r_ready_o      ( mif.r_ready           ),
        .slv_r_valid_i      ( mif.r_valid           ),
        .slv_r_rack_o       ( mif.r_rack            ),
        .slv_r_chan_i       ( mif.r_chan            ),

        // debug signals
        .ar_state_o         ( ar_state_o            ),
        .r_state_o          ( r_state_o             )
    );

    ace_write_unit #(
        .ci_write_req_t(ci_write_req_t),
        .ci_write_data_t(ci_write_data_t),
        .ci_write_resp_t(ci_write_resp_t),
        .ci_aw_chan_t(ci_aw_chan_t),
        .ci_w_chan_t(ci_w_chan_t),
        .ci_b_chan_t(ci_b_chan_t)
    ) i_ace_write_unit (
        .clk_i,
        .rst_ni,

        // Input - Write Request
        .write_req_ready_o  ( sif_wu.write_req_ready ),
        .write_req_valid_i  ( sif_wu.write_req_valid ),
        .write_req_i        ( sif_wu.write_req       ),
        // Output Channel - AXI AW channel
        .mst_aw_ready_i     ( mif.aw_ready           ),
        .mst_aw_valid_o     ( mif.aw_valid           ),
        .mst_aw_chan_o      ( mif.aw_chan            ),

        // Input - Write Data
        .write_data_ready_o ( sif_wu.write_data_ready),
        .write_data_valid_i ( sif_wu.write_data_valid),
        .write_data_i       ( sif_wu.write_data      ),
        // Output Channel - AXI W channel
        .mst_w_ready_i      ( mif.w_ready            ),
        .mst_w_valid_o      ( mif.w_valid            ),
        .mst_w_chan_o       ( mif.w_chan             ),

        // Input Channel - AXI B channel
        .slv_b_ready_o      ( mif.b_ready            ),
        .slv_b_valid_i      ( mif.b_valid            ),
        .slv_wack_o         ( mif.b_wack             ),
        .slv_b_chan_i       ( mif.b_chan             ),
        // Output - Write Response
        .write_resp_ready_i ( sif_wu.write_resp_ready),
        .write_resp_valid_o ( sif_wu.write_resp_valid),
        .write_resp_o       ( sif_wu.write_resp      ),

        // debug signals
        .aw_state_o(aw_state_o),
        .w_state_o(w_state_o),
        .b_state_o(b_state_o)
    );

    snoop_unit #(
        .ci_ac_req_t(ci_ac_req_t),
        .ci_cd_resp_t(ci_cd_resp_t),
        .ci_cr_resp_t(ci_cr_resp_t),
        .ci_ac_chan_t(ci_ac_chan_t),
        .ci_cr_chan_t(ci_cr_chan_t),
        .ci_cd_chan_t(ci_cd_chan_t)
    ) i_snoop_unit (
        .clk_i,
        .rst_ni,

        // Input Channel - AXI AC channel
        .slv_ac_ready_o     ( mif.ac_ready        ),
        .slv_ac_valid_i     ( mif.ac_valid        ),
        .slv_ac_chan_i      ( mif.ac_chan         ),
        // Output - AC Req
        .ac_req_ready_i     ( sif_su.ac_req_ready ),
        .ac_req_valid_o     ( sif_su.ac_req_valid ),
        .ac_req_o           ( sif_su.ac_req       ),
    
        // Input - CR resp
        .cr_resp_ready_o    ( sif_su.cr_resp_ready),
        .cr_resp_valid_i    ( sif_su.cr_resp_valid),
        .cr_resp_i          ( sif_su.cr_resp      ),
        // Output Channel - AXI CR channel
        .mst_cr_ready_i     ( mif.cr_ready        ),
        .mst_cr_valid_o     ( mif.cr_valid        ),
        .mst_cr_chan_o      ( mif.cr_chan         ),

        // Input - CD Resp
        .cd_resp_ready_o    ( sif_su.cd_resp_ready),
        .cd_resp_valid_i    ( sif_su.cd_resp_valid),
        .cd_resp_i          ( sif_su.cd_resp      ),
        // Output Channel - AXI CD channel
        .mst_cd_ready_i     ( mif.cd_ready        ),
        .mst_cd_valid_o     ( mif.cd_valid        ),
        .mst_cd_chan_o      ( mif.cd_chan         ),

        // debug signals
        .ac_state_o         ( ac_state_o          ),
        .cr_state_o         ( cr_state_o          ),
        .cd_state_o         ( cd_state_o          )
    );
  
endmodule
