
module mi_arbiter #(

) (
    input clk_i,
    input rst_ni,
    //*************************** MI AXI Read Unit ********************************
    // Input Channel - slave read unit interface 1
    rpf_mi_ru_if.slave  sif_ru_1,
    // Output Channel - master read interface
    rpf_mi_ru_if.master mif_ru,

    //*************************** MI AXI Write Unit *******************************
    // Input Channel - slave write unit interface 1
    rpf_mi_wu_if.slave  sif_wu_1,
    // Output Channel - master write unit interface
    rpf_mi_wu_if.master mif_wu

);

    //*************************** MI AXI Read Unit Abiter ************************
    assign sif_ru_1.read_req_ready      = mif_ru.read_req_ready;
    assign mif_ru.read_req_valid        = sif_ru_1.read_req_valid;
    assign mif_ru.read_req              = sif_ru_1.read_req;

    assign mif_ru.read_resp_ready       = sif_ru_1.read_resp_ready; 
    assign sif_ru_1.read_resp_valid     = mif_ru.read_resp_valid; 
    assign sif_ru_1.read_resp           = mif_ru.read_resp;

    //*************************** MI AXI Write Unit Abiter ***********************
    assign sif_wu_1.write_req_ready     = mif_wu.write_req_ready;
    assign mif_wu.write_req_valid       = sif_wu_1.write_req_valid;
    assign mif_wu.write_req             = sif_wu_1.write_req;

    assign sif_wu_1.write_data_ready    = mif_wu.write_data_ready;
    assign mif_wu.write_data_valid      = sif_wu_1.write_data_valid;
    assign mif_wu.write_data            = sif_wu_1.write_data;

    assign mif_wu.write_resp_ready      = sif_wu_1.write_resp_ready;
    assign sif_wu_1.write_resp_valid    = mif_wu.write_resp_valid;
    assign sif_wu_1.write_resp          = mif_wu.write_resp;
    
endmodule
