`timescale 1ns / 1ps

module it_gen_wrapper#(
    parameter integer CLK_FREQ_MHZ = 150, 
    parameter integer COUNTER_SIZE = 16,
    parameter integer GIC_PULSE_TICKS = 4,
    parameter integer GIC_FREQ_MHZ = 100
)
(  
    input clk_i,
    input rst_ni,
    
    (* X_INTERFACE_INFO = "xilinx.com:signal:interrupt:1.0 irq_o INTERRUPT" *)
    (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME irq_o, SENSITIVITY EDGE_RISING, PortWidth 1" *)
    output irq_o
);

it_gen #(
    .CLK_FREQ_MHZ(CLK_FREQ_MHZ), 
    .COUNTER_SIZE(COUNTER_SIZE),
    .GIC_PULSE_TICKS(GIC_PULSE_TICKS),
    .GIC_FREQ_MHZ(GIC_FREQ_MHZ)
) i_it_gen (  
    .clk_i(clk_i),
    .rst_ni(rst_ni),
    .irq_o(irq_o)
);

endmodule
