`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 29.07.2024 13:58:59
// Design Name: 
// Module Name: tb_div
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module tb_div;


    reg clk;
    reg rst;
 
    // Outputs
    wire d_out;
 
    // Instantiate the Unit Under Test (UUT)
    div uut (
        .clk(clk), 
        .rst(rst), 
        .d_out(d_out)
    );
 
    always
        #5 clk = ~clk;
 
    initial begin
        // Initialize Inputs
        clk = 0;
        rst = 1;
 
        #10 rst = 0;
 
        // Wait 100 ns for global reset to finish
        #100;
 
    end
 
endmodule