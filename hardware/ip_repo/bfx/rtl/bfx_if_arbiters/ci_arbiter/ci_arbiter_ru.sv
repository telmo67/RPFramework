
// Doing a Blocking Operation, otherwise we  have to keep track of the ID of
// the transaction and match that with the id of the Request and Response.
// That is overkill for now. The module doesn't accept more requests while the 
// current one isn't processed. However, we still need to match the response
// with the request. So we rely on a interface ID unique to each input interface.
// This module only supports 1 outstanding request at a time.

module ci_arbiter_ru #(
    parameter type ci_read_req_t = logic
) ( 
    input  logic        clk_i,
    input  logic        rst_ni,
    // Input Channel - slave read unit interface 1
    bfx_ci_ru_if.slave  sif_ru_1,
    // Input Channel - slave read interface 1
    bfx_ci_ru_if.slave  sif_ru_2,
    // Output Channel - master read interface
    bfx_ci_ru_if.master mif_ru, 

    // debug signals
    output logic [1:0]      state_o,
    output logic            sel_o
);

    typedef enum logic [1:0] {
        IDLE,
        SEND_REQ,
        WAIT_RESP
    } state_t;
    
    state_t state_n, state_q;
    logic sel_resp_n, sel_resp_q;
    logic arb_ready;
    logic arb_valid;

    assign state_o = state_q;

    assign sel_o = sel_resp_q;

    stream_arbiter #(
        .DATA_T(ci_read_req_t),
        .N_INP(2)
    ) i_arb_ci_ru_resp (
        .clk_i,
        .rst_ni,

        // Inputs to Mux
        .inp_ready_o    ( {sif_ru_1.read_req_ready, sif_ru_2.read_req_ready } ),
        .inp_valid_i    ( {sif_ru_1.read_req_valid, sif_ru_2.read_req_valid } ),
        .inp_data_i     ( {sif_ru_1.read_req,       sif_ru_2.read_req       } ),

        // Output Muxed
        .oup_ready_i    ( arb_ready ), 
        .oup_valid_o    ( arb_valid ),
        .oup_data_o     ( mif_ru.read_req)
    );


    stream_demux #(
        .N_OUP  (2)
    )i_demux_ci_ru_resp (
        .inp_ready_o ( mif_ru.read_resp_ready ),
        .inp_valid_i ( mif_ru.read_resp_valid ),
        .oup_sel_i   ( sel_resp_q), // Read or Write
        .oup_ready_i ( {sif_ru_1.read_resp_ready, sif_ru_2.read_resp_ready } ),
        .oup_valid_o ( {sif_ru_1.read_resp_valid, sif_ru_2.read_resp_valid } )
    );

    // stage logic
    always_comb begin
        sif_ru_1.read_resp = mif_ru.read_resp;
        sif_ru_2.read_resp = mif_ru.read_resp;  

        mif_ru.read_req_valid = 0;

        sel_resp_n = sel_resp_q;
        arb_ready = 1'b0;

        unique case (state_q)
        SEND_REQ: begin
            // Propagate the request 
            mif_ru.read_req_valid = arb_valid;
            arb_ready = mif_ru.read_req_ready;
            // Select the right response channel (Demux)
            sel_resp_n = (mif_ru.read_req.if_id == sif_ru_1.read_req.if_id) ? 1 : 0;
        end
        default: ;
        endcase
    end

    // Next stage logic
    always_comb begin
        state_n = state_q;

        unique case (state_q)
        IDLE: begin
            // Ensure that we can continue. We will be a man in the middle, so we
            // have to ensure the both parts are ready to go.
            if (arb_valid) state_n = SEND_REQ;
            else state_n = state_q;
        end
        SEND_REQ: begin
            if (mif_ru.read_req_ready && mif_ru.read_req_valid) state_n = WAIT_RESP;
        end
        WAIT_RESP: begin
            if (mif_ru.read_resp_valid && mif_ru.read_resp_ready) state_n = IDLE;
            else state_n = state_q;
        end
        default: begin
            state_n = IDLE;
        end
        endcase
    end                     

    // Sequential process
    always_ff @(posedge clk_i or negedge rst_ni) begin
        if (!rst_ni) begin
            state_q     <= IDLE;
            sel_resp_q  <= '0;
        end else begin
            state_q     <= state_n;
            sel_resp_q  <= sel_resp_n;
        end
    end

endmodule
