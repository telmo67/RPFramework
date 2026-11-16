module snoop_monitor_watchpoints #(
    parameter type wp_entry_t               = logic,
    parameter int unsigned NUM_ENTRIES      = 8
) (
    input  logic                            clk_i,
    input  logic                            rst_ni,

    //************************** Snoop Monitor Controller *******************************
    input  logic                            we_i,
    input  wp_entry_t                       entry_i,
    input  logic                            mode_i,
    input  logic [$clog2(NUM_ENTRIES)-1:0]  id_i,
    output logic                            w_done_o,
    output logic [$clog2(NUM_ENTRIES)-1:0]  id_o,  
    
    //************************** Snoop Monitor Comparator *******************************
    input  logic                            hit_en_i,
    input  logic [$clog2(NUM_ENTRIES)-1:0]  hit_id_i,
    output wp_entry_t                       all_entry_o[NUM_ENTRIES]
);

    wp_entry_t wp_entry_q[NUM_ENTRIES], wp_entry_n[NUM_ENTRIES];

    logic found;

    assign all_entry_o = wp_entry_q;

    always_comb begin
        for (int i=0; i<NUM_ENTRIES; i++) begin
            wp_entry_n[i] = wp_entry_q[i];
        end
        w_done_o = 1'b0;
        found = 1'b0;
        id_o = '0;

        // If hit and write happen on the same cycle, the hit is prioritised and only
        // a cycle later it completes the write operation.
        if (hit_en_i) begin
            if (wp_entry_q[hit_id_i].oneshot) begin
                wp_entry_n[hit_id_i].state = snp_monitor_pkg::COMPLETED;
            end
        end else if (we_i) begin
            for (int i=0; i<NUM_ENTRIES; i++) begin
                if (!found && 
                    (wp_entry_q[i].state == snp_monitor_pkg::FREE || 
                     wp_entry_q[i].state == snp_monitor_pkg::DELETED ||
                     wp_entry_q[i].state == snp_monitor_pkg::COMPLETED)) begin
                    
                    wp_entry_n[i] = entry_i;
                    found = 1'b1;
                    id_o = i;
                end
            end
        end else if (mode_i) begin
            if (wp_entry_n[id_i].state == snp_monitor_pkg::ACTIVE) begin
                wp_entry_n[id_i] = entry_i;
                found = 1'b1;
                id_o = id_i;
            end
        end
        
        w_done_o = (we_i && found) || (mode_i && found);
    end

    always_ff @(posedge clk_i or negedge rst_ni) begin
        if (!rst_ni) begin
            for (int i=0; i<NUM_ENTRIES; i++) begin
                wp_entry_q[i] <= '0;
            end
        end
        else begin
            for (int i=0; i<NUM_ENTRIES; i++) begin
                wp_entry_q[i] <= wp_entry_n[i];
            end
        end
    end
    
endmodule
