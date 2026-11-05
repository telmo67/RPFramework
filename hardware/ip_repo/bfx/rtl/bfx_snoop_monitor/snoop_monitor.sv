module snoop_monitor #(
    parameter type          snp_req_t       = logic, 
    parameter type          snp_mon_req_t   = logic,
    parameter type          wp_entry_t      = logic,
    parameter type          snp_usr_req_t   = logic,
    parameter type          snp_usr_resp_t  = logic,
    parameter int unsigned  NUM_ENTRIES     = 8
) (
    input logic                             clk_i,
    input logic                             rst_ni,
    
    //************************** BFX Controller ********************************
    bfx_snp_mon_if.slave                    snp_mon_sif,

    //************************* Snoop Handler Interface  ***********************
    bfx_snp_if.slave                        snp_ci_sif,

    //************************** User Accelerator Interface ******************************
    // Request
    output logic                                snp_usr_req_valid_o, 
    input  logic                                snp_usr_req_ready_i,
    output snp_usr_req_t                        snp_usr_req_o,             
    // Response
    input  logic                                snp_usr_resp_valid_i, 
    output logic                                snp_usr_resp_ready_o,
    input  snp_usr_resp_t                       snp_usr_resp_i,

    // Debug Sinals
    output logic                            w_done_o,
    output logic                            hit_en_o,
    output logic [2:0]                      mon_comp_state,
    output logic [2:0]                      mon_ctrl_state,
    output logic [$clog2(NUM_ENTRIES)-1:0]  wp_id,
    output logic [2:0]                      wp_entry_cnt
);

    // Connect <snoop_monitor_watchpoints> 2 <snoop_monitor_controller>
    logic wp_tab_we;
    logic wp_tab_mode;
    logic [$clog2(NUM_ENTRIES)-1:0] cnt_id;
    wp_entry_t instr_entry;
    //logic w_done;

    // Connect <snoop_monitor_watchpoints> 2 <snoop_monitor_comparator>
    //logic hit_en;
    logic [$clog2(NUM_ENTRIES)-1:0] hit_id;
    wp_entry_t all_entries[NUM_ENTRIES];

    snoop_monitor_controller #(
        .snp_mon_req_t(snp_mon_req_t),
        .wp_entry_t(wp_entry_t),
        .NUM_ENTRIES(NUM_ENTRIES)
    ) i_snoop_monitor_controller (
        .clk_i,
        .rst_ni,
        //************************** BFX Controller ********************************
        .snp_mon_sif,
        //********************* Snoop Monitor Watchpoints **************************
        .we_o(wp_tab_we),
        .mode_o(wp_tab_mode),
        .id_o(cnt_id),
        .entry_o(instr_entry),
        .w_done_i(w_done_o),
        .id_i(wp_id),
        // Debug Signals
        .state_o(mon_ctrl_state)
    );

    snoop_monitor_comparator #(
        .snp_req_t(snp_req_t),
        .wp_entry_t(wp_entry_t),
        .snp_usr_req_t(snp_usr_req_t),
        .snp_usr_resp_t(snp_usr_resp_t),
        .NUM_ENTRIES(NUM_ENTRIES)
    ) i_snoop_monitor_comparator (
        .clk_i,
        .rst_ni,
        //********************* Snoop Handler Interface  ***************************
        .snp_ci_sif,
        //********************* Snoop Monitor Watchpoints **************************
        .hit_en_o(hit_en_o),
        .hit_id_o(hit_id),
        .all_entry_i(all_entries),
        //************************** User Accelerator Interface ******************************
        // Request
        .snp_usr_req_valid(snp_usr_req_valid_o), 
        .snp_usr_req_ready(snp_usr_req_ready_i),
        .snp_usr_req(snp_usr_req_o),
        // Response       
        .snp_usr_resp_valid(snp_usr_resp_valid_i), 
        .snp_usr_resp_ready(snp_usr_resp_ready_o),
        .snp_usr_resp(snp_usr_resp_i),
        // Debug Signals
        .state_o(mon_comp_state)
    );

    snoop_monitor_watchpoints #(
        .wp_entry_t(wp_entry_t),
        .NUM_ENTRIES(NUM_ENTRIES)
    ) i_snoop_monitor_watchpoints (
        .clk_i,
        .rst_ni,
        //********************** Snoop Monitor Controller **************************
        .we_i(wp_tab_we),
        .mode_i(wp_tab_mode),
        .id_i(cnt_id),
        .entry_i(instr_entry),
        .w_done_o(w_done_o),
        .id_o(wp_id),  
        //********************** Snoop Monitor Comparator **************************
        .hit_en_i(hit_en_o),
        .hit_id_i(hit_id),
        .all_entry_o(all_entries),
        // Debug Signals
        .wp_entry_cnt_o(wp_entry_cnt)
    );
    
endmodule