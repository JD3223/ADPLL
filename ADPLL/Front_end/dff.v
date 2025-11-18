`timescale 1ns / 1ps

module dff(
    input d,
    input clk,
    input rst,
    output reg q
    );
    
always @ (posedge(clk), posedge(rst))
begin
    if (rst == 1)
        q <= 1'b0;
    else
        q <= d;
end
 
endmodule