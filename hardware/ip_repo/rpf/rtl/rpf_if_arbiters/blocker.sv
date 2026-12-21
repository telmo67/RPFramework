module blocker #(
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
    // Global Signals
    input logic clk_i,
    input logic rst_ni,
    //*************************** Snoop Handler **************************** 
    // Blocker signal indicating an in-process snoop handling
    input logic snoop_busy_i,

    //*************************** CI ACE Write Unit ************************
    // Input Channel - slave write unit interface
    rpf_ci_wu_if.slave  sif_wu,
    // Output Channel - master write unit interface
    rpf_ci_wu_if.master mif_wu,

    //*************************** CI ACE Read Unit ************************
    // Input Channel - slave write unit interface
    rpf_ci_ru_if.slave  sif_ru,
    // Output Channel - master write unit interface
    rpf_ci_ru_if.master mif_ru

);
    // This module disallows issuing new coherent transactions upon receiving a snoop 
    // request, until it finished processing.

    logic block;
    logic upper_hs, lower_hs;

    assign lower_hs = mif_ru.read_req_valid && mif_ru.read_req_ready;
    assign upper_hs = sif_ru.read_req_valid && sif_ru.read_req_ready;

    // Avoid timing mismatch between previously acknowledged transactions and the handshake 
    // of controller interfaces.
    always_ff @(posedge clk_i or negedge rst_ni) begin
        if (!rst_ni) begin
            block <= 1'b0;
        end 
        else begin
            if (lower_hs) begin
                block <= 1'b0;
            end 
            else if (upper_hs) begin
                block <= snoop_busy_i;
            end
        end
    end

    //*************************** CI ACE Read Unit Blocker *************************
    assign mif_ru.read_req_valid    = sif_ru.read_req_valid & ~block;
    assign sif_ru.read_req_ready    = mif_ru.read_req_ready & ~block;
    assign mif_ru.read_req          = sif_ru.read_req;

    assign mif_ru.read_resp_ready   = sif_ru.read_resp_ready; 
    assign sif_ru.read_resp_valid   = mif_ru.read_resp_valid; 
    assign sif_ru.read_resp         = mif_ru.read_resp; 

    //*************************** CI ACE Write Unit Blocker ************************
    assign mif_wu.write_req_valid    = sif_wu.write_req_valid  & ~block;
    assign sif_wu.write_req_ready    = mif_wu.write_req_ready  & ~block;
    assign mif_wu.write_req          = sif_wu.write_req;

    assign sif_wu.write_data_ready   = mif_wu.write_data_ready;
    assign mif_wu.write_data_valid   = sif_wu.write_data_valid;
    assign mif_wu.write_data         = sif_wu.write_data;

    assign mif_wu.write_resp_ready   = sif_wu.write_resp_ready; 
    assign sif_wu.write_resp_valid   = mif_wu.write_resp_valid; 
    assign sif_wu.write_resp         = mif_wu.write_resp; 

endmodule
