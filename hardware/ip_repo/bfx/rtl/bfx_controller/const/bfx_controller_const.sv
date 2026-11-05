module bfx_controller_const#(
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
    logic [2:0]             state_o
);

    typedef enum logic [3:0] {
        IDLE,
        R_SNOOP_REQ,
        W_SNOOP_REQ,
        R_NOSNOOP_REQ,
        W_NOSNOOP_REQ,
        R_SNOOP_RESP,
        W_SNOOP_DATA,
        W_SNOOP_RESP,
        R_NOSNOOP_RESP,
        W_NOSNOOP_DATA,
        W_NOSNOOP_RESP
    } controller_state_t;

    controller_state_t state_q, state_n;

    assign state_o = state_q;

    // State Logic
    always_comb begin
        // Default Values
        // Snoop Requests
        snp_req_ready_o = 1;
        snp_resp_valid_o = 1;
        snp_resp_o.crresp = 0;
        // Read No-Snoop
        mi_ru_if.read_req_valid = 1'b0;
        mi_ru_if.read_req.addr = 40'h0040000000;
        mi_ru_if.read_resp_ready = 1'b0;
        // Read Snoop
        ci_ru_mif.read_req_valid = 1'b0;
        ci_ru_mif.read_req.arid = 1'b0;
        ci_ru_mif.read_req.araddr = 44'h00040000000;
        ci_ru_mif.read_req.arlen = 8'h3;
        ci_ru_mif.read_req.arsize = 3'b100;
        ci_ru_mif.read_req.arburst = axi_pkg::BURST_INCR;
        ci_ru_mif.read_req.arlock = 1'b0;
        ci_ru_mif.read_req.arcache = 4'b1111;
        ci_ru_mif.read_req.arprot = 3'b011;
        ci_ru_mif.read_req.arqos = 1'b0;
        ci_ru_mif.read_req.arregion = 1'b0; 
        ci_ru_mif.read_req.aruser = 1'b0;
        ci_ru_mif.read_req.arbar = 1'b0;
        ci_ru_mif.read_req.ardomain = 2'b10;
        ci_ru_mif.read_req.arsnoop = 4'b0000;
        ci_ru_mif.read_req.if_id = bfx_ci_pkg::BFX_CONTROLLER_ID;
        ci_ru_mif.read_resp_ready = 1'b0;
        // Write No-Snoop
        mi_wu_if.write_req_valid = 1'b0;
        mi_wu_if.write_req.addr = 40'h0040000000;
        mi_wu_if.write_data_valid = 1'b0;   
        mi_wu_if.write_data.cache_line = {128'hFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF, 
                                          128'hDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDD, 
                                          128'hEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEE, 
                                          128'hCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCC};
        mi_wu_if.write_resp_ready = 1'b1;
        // Write Snoop
        ci_wu_mif.write_req_valid = 1'b0;
        ci_wu_mif.write_req.awaddr = 44'h00040000000;
        ci_wu_mif.write_req.awsnoop = 3'b001;
        ci_wu_mif.write_req.awdomain = 2'b10;
        ci_wu_mif.write_data_valid = 1'b0;
        ci_wu_mif.write_data.cache_line = {128'hFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF, 
                                           128'hDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDD, 
                                           128'hEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEE, 
                                           128'hCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCC};
        ci_wu_mif.write_resp_ready = 1'b0;

        unique case(state_q) 
        IDLE: begin
            // Default Values
        end
        R_SNOOP_REQ: begin
            ci_ru_mif.read_req_valid = 1'b1;
        end
        R_SNOOP_RESP: begin
            ci_ru_mif.read_resp_ready = 1'b1;
        end
        W_SNOOP_REQ: begin
            ci_wu_mif.write_req_valid = 1'b1;
        end
        W_SNOOP_DATA: begin
            ci_wu_mif.write_data_valid = 1'b1;
        end
        W_SNOOP_RESP: begin
            ci_wu_mif.write_resp_ready = 1'b1;
        end
        R_NOSNOOP_REQ: begin
            mi_ru_if.read_req_valid = 1'b1;
        end
        R_NOSNOOP_RESP: begin
            mi_ru_if.read_resp_ready = 1'b1;
        end
        W_NOSNOOP_REQ: begin
            mi_wu_if.write_req_valid = 1'b1;
        end
        W_NOSNOOP_DATA: begin
            mi_wu_if.write_data_valid = 1'b1;
        end
        W_NOSNOOP_RESP: begin
            mi_wu_if.write_resp_ready = 1'b1;
        end
        default: begin
            // Read No-Snoop
            mi_ru_if.read_resp_ready = 1'b0;
            mi_ru_if.read_req_valid = 1'b0;
            // Read Snoop
            ci_ru_mif.read_resp_ready = 1'b0;
            ci_ru_mif.read_req_valid = 1'b0;
            // Write No-Snoop
            mi_wu_if.write_resp_ready = 1'b0;
            mi_wu_if.write_req_valid = 1'b0;
            mi_wu_if.write_data_valid = 1'b0;
            // Write Snoop
            ci_wu_mif.write_req_valid = 1'b0;
            ci_wu_mif.write_data_valid = 1'b0;
            ci_wu_mif.write_resp_ready = 1'b0;
        end
        endcase
    end 

    // State Transition Logic
    always_comb begin

        state_n = state_q;

        unique case(state_q)
        IDLE: begin
            if (regs_if.ro_control_EN) begin
                unique case(regs_if.ro_control_FUNC)
                4'b0001: begin
                    state_n = R_SNOOP_REQ;
                end
                4'b0010: begin
                    state_n = W_SNOOP_REQ;
                end
                4'b0011: begin
                    state_n = R_NOSNOOP_REQ;
                end
                4'b0100: begin
                    state_n = W_NOSNOOP_REQ;
                end
                default: begin
                    state_n = IDLE;
                end
                endcase
            end
        end
        R_SNOOP_REQ: begin
            if (ci_ru_mif.read_req_valid && ci_ru_mif.read_req_ready) state_n = R_SNOOP_RESP;
        end
        R_SNOOP_RESP: begin
            if (ci_ru_mif.read_resp_valid && ci_ru_mif.read_resp_ready) state_n = IDLE;
        end
        W_SNOOP_REQ: begin
            if (ci_wu_mif.write_req_ready && ci_wu_mif.write_req_valid) state_n = W_SNOOP_DATA;
        end
        W_SNOOP_DATA: begin
            if (ci_wu_mif.write_data_ready && ci_wu_mif.write_data_valid) state_n = W_SNOOP_RESP;
        end
        W_SNOOP_RESP: begin
            if (ci_wu_mif.write_resp_ready && ci_wu_mif.write_resp_valid) state_n = IDLE;
        end
        R_NOSNOOP_REQ: begin
            if (mi_ru_if.read_req_valid && mi_ru_if.read_req_ready) state_n = R_NOSNOOP_RESP;
        end
        R_NOSNOOP_RESP: begin
            if (mi_ru_if.read_resp_valid && mi_ru_if.read_resp_ready) state_n = IDLE;
        end
        W_NOSNOOP_REQ: begin
            if (mi_wu_if.write_req_ready && mi_wu_if.write_req_valid) state_n = W_NOSNOOP_DATA;
        end
        W_NOSNOOP_DATA: begin
            if (mi_wu_if.write_data_ready && mi_wu_if.write_data_valid) state_n = W_NOSNOOP_RESP;
        end
        W_NOSNOOP_RESP: begin
            if (mi_wu_if.write_resp_ready && mi_wu_if.write_resp_valid) state_n = IDLE;
        end
        default: begin
            state_n = state_q;
        end

        endcase
    end

    // State Machine Logic
    always_ff @(posedge clk_i or negedge rst_ni) begin
        if (!rst_ni) begin
            state_q <= IDLE;
        end
        else begin
            state_q <= state_n;
        end
    end    

endmodule
