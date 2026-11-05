`include "bfx_mvc_pkg.sv"

module bfx_controller_old#(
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
        parameter type acaddr_t = logic,
        parameter type addr_t = logic,
        parameter type cache_line_t = logic
)   (
        input  logic             clk_i,
        input  logic             rst_ni,

        // ---------------------------------------------------------------------
        // Temporary
        // ---------------------------------------------------------------------
        output logic                   req_ready_o,
        input  logic                   req_valid_i,
        input  bfx_mvc_pkg::mvc_req_t  mvc_req_i,
        // ---------------------------------------------------------------------

        //******************************** Memory Interface  *******************
        // Output - Read Request
        input  logic            read_req_ready_i,
        output logic            read_req_valid_o,
        output mi_read_req_t    read_req_o,
        // Input - Read Response (Including Data)
        output  logic           read_resp_ready_o,
        input   logic           read_resp_valid_i,
        input   mi_read_resp_t  read_resp_i,

        // // Output - Write Request
        // input  logic            write_req_ready_i,
        // output logic            write_req_valid_o,
        // output mi_write_req_t   write_req_o,
        // // Output - Write Data
        // input  logic            write_data_ready_i,
        // output logic            write_data_valid_o,
        // output mi_write_data_t  write_data_o,
        // // Input - Write Response
        // output  logic           write_resp_ready_o,
        // input   logic           write_resp_valid_i,
        // input   mi_write_resp_t write_resp_i,

        //****************************** Coherent Interface  *******************
        // Output - Snoop Request
        input  logic            brn_req_ready_i,
        output logic            brn_req_valid_o,
        output ci_read_req_t    brn_req_o,
        // Input - Snoop Response 
        output logic            brn_resp_ready_o,
        input  logic            brn_resp_valid_i,
        input  ci_read_resp_t   brn_resp_i

    );

//------------------------------------------------------------------------------
// Internal Module Signals
//------------------------------------------------------------------------------
    logic                   req_valid;

//------------------------------------------------------------------------------

    fetch_n_burn #(
        .mvc_req_t      (bfx_mvc_pkg::mvc_req_t),
        .mvc_pf_t       (bfx_mvc_pkg::mvc_pf_t),
        .mvc_inj_t      (bfx_mvc_pkg::mvc_inj_t),
        .mvc_brn_t      (bfx_mvc_pkg::mvc_brn_t),
        .cache_set_t    (bfx_mvc_pkg::cache_set_t),
        .mi_read_req_t  (mi_read_req_t),
        .mi_read_resp_t (mi_read_resp_t),
        .ci_read_req_t  (ci_read_req_t),
        .ci_read_resp_t (ci_read_resp_t),
        .acaddr_t       (acaddr_t),
        .addr_t         (addr_t),
        .cache_line_t   (cache_line_t)
    ) i_fetch_n_burn (
        .clk_i        (clk_i),
        .rst_ni       (rst_ni),
        
        // Input Channel - f-n-b Request
        .req_ready_o  ( req_ready_o ),
        .req_valid_i  ( req_valid   ),
        .req_i        ( mvc_req_i   ),

        //****************************** Memory Interface  *********************
        // Output - Memory Interface Read Request
        .mi_read_req_ready_i  (read_req_ready_i),
        .mi_read_req_valid_o  (read_req_valid_o),
        .mi_read_req_o        (read_req_o       ),
        // Input - Memory Interface Read Response (Including Data)
        .mi_read_resp_ready_o (read_resp_ready_o),
        .mi_read_resp_valid_i (read_resp_valid_i),
        .mi_read_resp_i       (read_resp_i      ),

        //****************************** Coherent Interface  *******************
        // Output [<bfx_controller> 2 <top_module>] - Snoop Request
        .ci_brn_req_ready_i    ( brn_req_ready_i ),
        .ci_brn_req_valid_o    ( brn_req_valid_o ),
        .ci_brn_req_o          ( brn_req_o       ),
        // Input [<top_module> 2 <bfx_controller>] - Snoop Response 
        .ci_brn_resp_ready_o   ( brn_resp_ready_o),
        .ci_brn_resp_valid_i   ( brn_resp_valid_i),
        .ci_brn_resp_i         ( brn_resp_i      )
     );

    typedef enum logic [2:0] {
        IDLE,
        BFX_FETCH_BURN
    } state_t;

    state_t state_n, state_q;

    // stage logic
    always_comb begin
        // Default Values
        req_valid = 0;

        unique case (state_q)
        IDLE: begin
        end
        BFX_FETCH_BURN: begin
            req_valid   = 1;
        end
        default: ;
        endcase
    end

    // Next stage logic
    always_comb begin
        state_n = state_q;

        unique case (state_q)
        IDLE: begin
            if(req_valid_i) state_n = BFX_FETCH_BURN;
            else state_n = state_q;
        end
        BFX_FETCH_BURN: begin
            if(req_ready_o) state_n = IDLE;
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
        state_q <= IDLE;
        end else begin
        state_q <= state_n;
        end
    end

endmodule
