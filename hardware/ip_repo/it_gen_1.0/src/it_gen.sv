`timescale 1ns / 1ps

module it_gen #(
    parameter int unsigned CLK_FREQ_MHZ = 150, 
    parameter int unsigned COUNTER_SIZE = 16,
    parameter int unsigned GIC_PULSE_TICKS = 4,
    parameter int unsigned GIC_FREQ_MHZ = 100
)
(  
    input logic clk_i,
    input logic rst_ni,
    output logic irq_o
);
   
    localparam int unsigned PULSE_COUNTER_TICKS = (GIC_PULSE_TICKS * CLK_FREQ_MHZ)/GIC_FREQ_MHZ;
    localparam int unsigned PULSE_COUNTER_WIDTH = (PULSE_COUNTER_TICKS <= 1) ? 1 : $clog2(PULSE_COUNTER_TICKS);

    typedef enum logic {
        COUNT,
        IRQ
    } state_t;
    
    state_t state_q, state_n;
    
    logic [COUNTER_SIZE-1:0] cnt_q, cnt_n;
    logic [PULSE_COUNTER_WIDTH-1:0] pulse_cnt_q, pulse_cnt_n;
      
    always_comb begin
        state_n = state_q;
        cnt_n = cnt_q;
        pulse_cnt_n = pulse_cnt_q;
        irq_o = 1'b0;
    
        unique case(state_q)
            COUNT: begin
                pulse_cnt_n = '0;
                cnt_n = cnt_q + 1;
                
                if (cnt_q == '1) state_n = IRQ;
            end
            IRQ: begin
                cnt_n = '0;
                irq_o = 1'b1;
                pulse_cnt_n = pulse_cnt_q + 1;
                if (pulse_cnt_q == PULSE_COUNTER_TICKS - 1) state_n = COUNT;
            end
            default: begin
        
            end
        endcase
    end
    
    always_ff @(posedge clk_i or negedge rst_ni) begin
        if (!rst_ni) begin
            state_q <= COUNT;
            cnt_q <= '0;
            pulse_cnt_q <= '0;
        end
        else begin
            state_q <= state_n;
            cnt_q <= cnt_n;
            pulse_cnt_q <= pulse_cnt_n;
        end
    end 
    
endmodule
