module snoop_monitor_controller #(
    parameter type          snp_mon_req_t   = logic,
    parameter type          wp_entry_t      = logic,
    parameter int unsigned  NUM_ENTRIES     = 8
) (
    input  logic                            clk_i,
    input  logic                            rst_ni,

    //************************** BFX Controller ********************************
    bfx_snp_mon_if.slave                    snp_mon_sif,

    //************************** Snoop Monitor Watchpoints *********************
    output logic                            we_o, 
    output logic                            mode_o,
    output logic [$clog2(NUM_ENTRIES)-1:0]  id_o,
    output wp_entry_t                       entry_o,
    input  logic                            w_done_i,
    input  logic [$clog2(NUM_ENTRIES)-1:0]  id_i,

    // Debug Signals
    output logic [2:0]      state_o
);

    import snp_monitor_pkg::monitor_op_t;
    import snp_monitor_pkg::wp_state_t;

    typedef enum logic [2:0] { 
        IDLE,
        ADD,
        REMOVE,
        EDIT,
        RESP,
        ERROR
    } state_t;

    state_t state_q, state_n;

    snp_mon_req_t snp_mon_req_q, snp_mon_req_n;

    logic [$clog2(NUM_ENTRIES)-1:0] id_q, id_n;

    assign state_o = state_q;

    // State Logic
    always_comb begin
        // Default Values
        snp_mon_sif.req_ready = 1'b0;
        snp_mon_req_n = snp_mon_req_q;
        snp_mon_sif.resp_valid = 1'b0;
        snp_mon_sif.resp = '0;
        we_o = 1'b0;
        mode_o = 1'b0;
        id_o = '0;
        entry_o = '0;
        id_n = id_q;

        unique case (state_q)
            IDLE: begin
                snp_mon_sif.req_ready = 1'b1;
                snp_mon_req_n = snp_mon_sif.req;
            end
            ADD: begin
                we_o = 1'b1;
                entry_o.state = snp_monitor_pkg::ACTIVE;
                entry_o.addr = snp_mon_req_q.addr;
                entry_o.all_addr = snp_mon_req_q.all_addr;
                entry_o.s_type = snp_mon_req_q.s_type;
                entry_o.all_type = snp_mon_req_q.all_type;
                entry_o.size = snp_mon_req_q.size;
                entry_o.oneshot = snp_mon_req_q.oneshot;
                id_n = id_i;
            end
            REMOVE: begin
                mode_o = 1'b1;
                id_o = snp_mon_req_q.id;
                entry_o.state = snp_monitor_pkg::DELETED;
                entry_o.addr = snp_mon_req_q.addr;
                entry_o.all_addr = snp_mon_req_q.all_addr;
                entry_o.s_type = snp_mon_req_q.s_type;
                entry_o.all_type = snp_mon_req_q.all_type;
                entry_o.size = snp_mon_req_q.size;
                entry_o.oneshot = snp_mon_req_q.oneshot;
                id_n = id_i;
            end
            EDIT: begin
                mode_o = 1'b1;
                id_o = snp_mon_req_q.id;
                entry_o.state = snp_monitor_pkg::ACTIVE;
                entry_o.addr = snp_mon_req_q.addr;
                entry_o.all_addr = snp_mon_req_q.all_addr;
                entry_o.s_type = snp_mon_req_q.s_type;
                entry_o.all_type = snp_mon_req_q.all_type;
                entry_o.size = snp_mon_req_q.size;
                entry_o.oneshot = snp_mon_req_q.oneshot;
                id_n = id_i;
            end
            RESP: begin
                snp_mon_sif.resp_valid = 1'b1;
                snp_mon_sif.resp.error = 1'b0;
                snp_mon_sif.resp.id = id_q;
            end
            ERROR: begin
                snp_mon_sif.resp_valid = 1'b1;
                snp_mon_sif.resp.error = 1'b1;
                snp_mon_sif.resp.id = '0;
            end
            default: begin
                // Default Values
            end
        endcase
    end

    // State Transition Logic
    always_comb begin
        state_n = state_q;

        unique case (state_q)
            IDLE: begin
                if (snp_mon_sif.req_valid) begin
                    unique case (snp_mon_sif.req.op)
                        snp_monitor_pkg::ADD: begin
                            state_n = ADD;
                        end
                        snp_monitor_pkg::REMOVE: begin
                            state_n = REMOVE;
                        end
                        snp_monitor_pkg::EDIT: begin
                            state_n = EDIT;
                        end
                        default: begin
                            state_n = ERROR;
                        end
                    endcase
                end
            end
            ADD: begin
                if (w_done_i) state_n = RESP;
                else state_n = ERROR;
            end
            REMOVE: begin
                if (w_done_i) state_n = RESP;
                else state_n = ERROR;
            end
            EDIT: begin
                if (w_done_i) state_n = RESP;
                else state_n = ERROR;
            end
            RESP: begin
                if (snp_mon_sif.resp_ready) state_n = IDLE;
            end
            ERROR: begin
                if (snp_mon_sif.resp_ready) state_n = IDLE;
            end
            default: begin
                state_n = IDLE;
            end
        endcase
    end

    always_ff @(posedge clk_i or negedge rst_ni) begin
        if (!rst_ni) begin
            state_q <= IDLE;
            snp_mon_req_q <= '0;
            id_q <= '0;
        end
        else begin
            state_q <= state_n;
            snp_mon_req_q <= snp_mon_req_n;
            id_q <= id_n;
        end
    end
    
endmodule