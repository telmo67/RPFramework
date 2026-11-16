
module write_unit #(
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
    input   logic               clk_i,
    input   logic               rst_ni,
    // AW Channel --------------------------------------------------------------
    // Input - Write Request
    output logic            write_req_ready_o,
    input  logic            write_req_valid_i,
    input  mi_write_req_t      write_req_i,
    // Output Channel - AXI AW channel
    input   logic           mst_aw_ready_i,
    output  logic           mst_aw_valid_o,
    output  mi_aw_chan_t       mst_aw_chan_o,
    // W Channel ---------------------------------------------------------------
    // Input - Write Data
    output logic            write_data_ready_o,
    input  logic            write_data_valid_i,
    input  mi_write_data_t     write_data_i,
    // Output Channel - AXI W channel
    input   logic           mst_w_ready_i,
    output  logic           mst_w_valid_o,
    output  mi_w_chan_t        mst_w_chan_o,
    // B Channel ---------------------------------------------------------------
    // Input Channel - AXI B channel
    output  logic           slv_b_ready_o,
    input   logic           slv_b_valid_i,
    input   mi_b_chan_t        slv_b_chan_i,
    // Output - Write Response
    input   logic           write_resp_ready_i,
    output  logic           write_resp_valid_o,
    output  mi_write_resp_t    write_resp_o
);
    aw_chan #(
        .mi_write_req_t    ( mi_write_req_t   ),
        .mi_aw_chan_t      ( mi_aw_chan_t     )
    ) i_aw_chan (
        .clk_i              ( clk_i                 ),
        .rst_ni             ( rst_ni                ),
         // Input - Write Request
        .write_req_ready_o  ( write_req_ready_o     ),
        .write_req_valid_i  ( write_req_valid_i     ),
        .write_req_i        ( write_req_i           ),
        // Output Channel - AXI AW channel
        .mst_aw_ready_i     ( mst_aw_ready_i        ),
        .mst_aw_valid_o     ( mst_aw_valid_o        ),
        .mst_aw_chan_o      ( mst_aw_chan_o         )   
    );
    
    w_chan #(
        .mi_write_data_t   ( mi_write_data_t   ),
        .mi_w_chan_t       ( mi_w_chan_t      )
    ) i_w_chan (
        .clk_i              ( clk_i                 ),
        .rst_ni             ( rst_ni                ),
        // Input - Write Data
        .write_data_ready_o ( write_data_ready_o    ),
        .write_data_valid_i ( write_data_valid_i    ),
        .write_data_i       ( write_data_i          ),
        // Output Channel - AXI W channel
        .mst_w_ready_i      ( mst_w_ready_i         ),
        .mst_w_valid_o      ( mst_w_valid_o         ),
        .mst_w_chan_o       ( mst_w_chan_o          )
    );
    
    b_chan #(
        .mi_b_chan_t       ( mi_b_chan_t      ),
        .mi_write_resp_t   ( mi_write_resp_t  )
    ) i_b_chan (
        .clk_i              ( clk_i                 ),
        .rst_ni             ( rst_ni                ),
        // Input Channel - AXI B channel
        .slv_b_ready_o      ( slv_b_ready_o         ),
        .slv_b_valid_i      ( slv_b_valid_i         ),
        .slv_b_chan_i       ( slv_b_chan_i          ),
        // Output - Write Response
        .write_resp_ready_i ( write_resp_ready_i    ),
        .write_resp_valid_o ( write_resp_valid_o    ),
        .write_resp_o       ( write_resp_o          )
    );


endmodule
