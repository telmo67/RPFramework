
module memory_interface #(
    // Read Request struct type
    parameter type mi_read_req_t = logic,
    // Read Response struct type
    parameter type mi_read_resp_t = logic,
    // AXI AR channel struct type
    parameter type mi_ar_chan_t = logic,
    // AXI R channel struct type
    parameter type mi_r_chan_t = logic,
    // Write Request struct type
    parameter type mi_write_req_t = logic,
    // Write Data struct type
    parameter type mi_write_data_t = logic,
    // Write Response struct type
    parameter type mi_write_resp_t = logic,
    // AXI AW channel struct type
    parameter type mi_aw_chan_t = logic,
    // AXI W channel struct type
    parameter type mi_w_chan_t = logic,
    // AXI B channel struct type
    parameter type mi_b_chan_t = logic
) ( 
    input  logic                clk_i,
    input  logic                rst_ni,
    //******************************** Read Unit *******************************
    bfx_mi_ru_if.slave sif_ru, 

    //******************************** Write Unit ******************************
    bfx_mi_wu_if.slave sif_wu, 

    //********************************** AXI ***********************************
    bfx_axi_if.master mif
);

    read_unit #(
        .mi_read_req_t     ( mi_read_req_t    ),
        .mi_read_resp_t    ( mi_read_resp_t   ),
        .mi_ar_chan_t      ( mi_ar_chan_t       ),
        .mi_r_chan_t       ( mi_r_chan_t        )
    ) i_read_unit (
        .clk_i              ( clk_i             ),
        .rst_ni             ( rst_ni            ),
        // Input Channel - Read Request
        .read_req_ready_o   ( sif_ru.read_req_ready  ),
        .read_req_valid_i   ( sif_ru.read_req_valid  ),
        .read_req_i         ( sif_ru.read_req        ),
        // Output Channel - Read Response (Including Data)
        .read_resp_ready_i  ( sif_ru.read_resp_ready ),
        .read_resp_valid_o  ( sif_ru.read_resp_valid ),
        .read_resp_o        ( sif_ru.read_resp       ),
        // Output Channel - AXI AR channel
        .mst_ar_ready_i     ( mif.ar_ready      ),
        .mst_ar_valid_o     ( mif.ar_valid      ),
        .mst_ar_chan_o      ( mif.ar_chan       ),
        // Input Channel - AXI R channel
        .slv_r_ready_o      ( mif.r_ready       ),
        .slv_r_valid_i      ( mif.r_valid       ),
        .slv_r_chan_i       ( mif.r_chan        )
    );

    write_unit #(
        .mi_write_req_t    ( mi_write_req_t   ),
        .mi_write_data_t   ( mi_write_data_t  ),
        .mi_write_resp_t   ( mi_write_resp_t  ),
        .mi_aw_chan_t      ( mi_aw_chan_t     ),
        .mi_w_chan_t       ( mi_w_chan_t      ),
        .mi_b_chan_t       ( mi_b_chan_t      )
    ) i_write_unit (
        .clk_i      (clk_i),
        .rst_ni     (rst_ni),
        // Input - Write Request
        .write_req_ready_o  ( sif_wu.write_req_ready ),
        .write_req_valid_i  ( sif_wu.write_req_valid ),
        .write_req_i        ( sif_wu.write_req       ),
        // Output Channel - AXI AW channel
        .mst_aw_ready_i     ( mif.aw_ready      ),
        .mst_aw_valid_o     ( mif.aw_valid      ),
        .mst_aw_chan_o      ( mif.aw_chan       ),
        // Input - Write Data
        .write_data_ready_o ( sif_wu.write_data_ready),
        .write_data_valid_i ( sif_wu.write_data_valid),
        .write_data_i       ( sif_wu.write_data      ),
        // Output Channel - AXI W channel
        .mst_w_ready_i      ( mif.w_ready       ),
        .mst_w_valid_o      ( mif.w_valid       ),
        .mst_w_chan_o       ( mif.w_chan        ),
        // Input Channel - AXI B channel
        .slv_b_ready_o      ( mif.b_ready       ),
        .slv_b_valid_i      ( mif.b_valid       ),
        .slv_b_chan_i       ( mif.b_chan        ),
        // Output - Write Response
        .write_resp_ready_i ( sif_wu.write_resp_ready),
        .write_resp_valid_o ( sif_wu.write_resp_valid),
        .write_resp_o       ( sif_wu.write_resp      )
    );
  
endmodule
