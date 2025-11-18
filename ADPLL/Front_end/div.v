`timescale 1ns / 1ps
module div(
    input clk,
    input rst,
    
    output d_out
    );
    
    wire [2:0] din;
    
     assign d_out = din[2];

    dff inst1 (.clk(clk),.rst(rst),.d(~din[0]),.q(din[0]));
    dff inst2 (.clk(din[0]),.rst(rst),.d(~din[1]),.q(din[1]));
    dff inst3 (.clk(din[1]),.rst(rst),.d(~din[2]),.q(din[2]));
   

    endmodule
 
