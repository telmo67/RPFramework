module snoop_monitor_comparator #(
    parameter type          snp_req_t       = logic,
    parameter type          wp_entry_t      = logic,
    parameter type          snp_usr_req_t   = logic,
    parameter type          snp_usr_resp_t  = logic,
    parameter int unsigned  NUM_ENTRIES     = 8
) (
    input logic                                 clk_i,
    input logic                                 rst_ni,

    //************************** Snoop Handler Interface   *******************************
    bfx_snp_if.slave                            snp_ci_sif,

    //************************** Snoop Monitor Watchpoints *******************************
    output logic                                hit_en_o,
    output logic [$clog2(NUM_ENTRIES)-1:0]      hit_id_o,
    input  wp_entry_t                           all_entry_i[NUM_ENTRIES],

    //************************** User Accelerator Interface ******************************
    // Request
    output logic                                snp_usr_req_valid, 
    input  logic                                snp_usr_req_ready,
    output snp_usr_req_t                        snp_usr_req,             
    // Response
    input  logic                                snp_usr_resp_valid, 
    output logic                                snp_usr_resp_ready,
    input  snp_usr_resp_t                       snp_usr_resp,

    // Debug Signals
    output logic [2:0]                          state_o
);

    typedef enum logic [2:0] {
        IDLE,
        COMP,
        USR_REQ,
        USR_RESP,
        SEND,
        DUMMY
    } state_t;  

    state_t state_q, state_n;

    snp_req_t snp_req_q, snp_req_n;

    logic found;

    logic addr_match, type_match;

    logic [$clog2(NUM_ENTRIES)-1:0] hit_id_q, hit_id_n;

    snp_usr_resp_t snp_usr_resp_q, snp_usr_resp_n; 

    assign state_o = state_q;

    assign hit_id_o = (hit_en_o) ? hit_id_q : '0;

    // State Logic
    always_comb begin
        // Default Values
        snp_ci_sif.snp_req_ready = 1'b0;
        snp_req_n = snp_req_q;
        snp_usr_resp_n = snp_usr_resp_q; 
        snp_ci_sif.snp_resp_valid = 1'b0;
        snp_ci_sif.snp_resp = '0;

        snp_usr_req_valid = 1'b0;
        snp_usr_req = '0;
        snp_usr_resp_ready = 1'b0;

        hit_en_o = 1'b0;
        hit_id_n = hit_id_q;
        addr_match = 1'b0;
        type_match = 1'b0;
        found = 1'b0;

        unique case (state_q)
            IDLE: begin
                snp_ci_sif.snp_req_ready = 1'b1;
                snp_req_n = snp_ci_sif.snp_req;
            end
            COMP: begin
                // Multiple hits: Priority first
                // Not accouting for cache-unaligned addresses
                for (int i=0; i<NUM_ENTRIES; i++) begin
                    addr_match = all_entry_i[i].all_addr || ((snp_req_q.acaddr >= all_entry_i[i].addr) &&
                                 (snp_req_q.acaddr <  all_entry_i[i].addr + (1 << all_entry_i[i].size)));
                    type_match = all_entry_i[i].all_type || (snp_req_q.acsnoop == all_entry_i[i].s_type);
                    if (!found && addr_match && type_match &&
                        (all_entry_i[i].state == snp_monitor_pkg::ACTIVE)) begin
                        hit_en_o = 1'b1;
                        hit_id_n = i;
                        found = 1'b1;
                    end
                end
            end
            USR_REQ: begin
                snp_usr_req_valid = 1'b1;
                snp_usr_req.id = hit_id_q;
                snp_usr_req.addr = snp_req_q.acaddr;
                snp_usr_req.snoop = snp_req_q.acsnoop;
            end
            USR_RESP: begin
                snp_usr_resp_ready = 1'b1;
                snp_usr_resp_n = snp_usr_resp;
            end
            SEND: begin
                snp_ci_sif.snp_resp_valid = 1'b1;
                snp_ci_sif.snp_resp.crresp = snp_usr_resp_q.crresp;
                snp_ci_sif.snp_resp.cache_line = snp_usr_resp_q.cache_line;
            end
            DUMMY: begin
                snp_ci_sif.snp_resp_valid = 1'b1;
                snp_ci_sif.snp_resp.crresp = '0;
                snp_ci_sif.snp_resp.cache_line = '0;
            end
            default: begin
                // Default Values
            end
        endcase 
    end          

    // State Transaction Logic
    always_comb begin
        state_n = state_q;

        unique case (state_q)
            IDLE: begin
                if (snp_ci_sif.snp_req_valid) state_n = COMP;
            end
            COMP: begin
                if (found) state_n = USR_REQ;
                else state_n = DUMMY;
            end
            USR_REQ: begin
                if (snp_usr_req_ready) state_n = USR_RESP;
            end
            USR_RESP: begin
                if (snp_usr_resp_valid && (hit_id_q == snp_usr_resp.id)) state_n = SEND;
            end
            SEND: begin
                if (snp_ci_sif.snp_resp_ready) state_n = IDLE;
            end
            DUMMY: begin
                if (snp_ci_sif.snp_resp_ready) state_n = IDLE;
            end
            default: begin
                state_n = IDLE;
            end
        endcase 
    end 

    always_ff @(posedge clk_i or negedge rst_ni) begin
        if (!rst_ni) begin
            state_q <= IDLE;
            snp_req_q <= '0;
            hit_id_q <= '0;
            snp_usr_resp_q <= '0; 
        end
        else begin
            state_q <= state_n;
            snp_req_q <= snp_req_n;
            hit_id_q <= hit_id_n;
            snp_usr_resp_q <= snp_usr_resp_n; 
        end
    end

endmodule