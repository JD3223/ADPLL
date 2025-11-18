`timescale 1ns / 1ps


  module recursive_filter( up_down, clk, rst, w_out, tdc_count_val );
    
    input clk;
    input rst;
    input up_down;
    input [3:0] tdc_count_val;
    
    output [6:0] w_out;
    
    reg  [6:0] reg1;
    reg  [5:0] reg2;
    
    wire [5:0] weighted_val;
    wire [6:0] wire1;
    wire [5:0] wire2;    
    //  wire w_up_down;

    assign weighted_val = reg1 >> 1 ;
    assign wire1        = weighted_val + reg2;
    assign w_out        = reg1;    
    
    always @( posedge clk ) begin
        if( !rst ) begin
            reg1 <= 6'b000000;
            reg2 <= 6'b000000;
        end
        else begin
            reg2 <= weighted_val;     
            if( up_down ) begin
              reg1 <= tdc_count_val + wire1;
            end   
            else begin
              reg1 <= tdc_count_val - wire1;     
            end
        end
          
    end
   
  endmodule
  
    