`timescale 1ns / 1ps


module nco_top(
   input run  ,
   
     input [20:0] en_col0,en_col1,en_col2,en_col3,en_col4,en_col5,
     output o_clk
    );
    
    wire w0,w1,w2,w3,w4,w5;
    wire w_out;
    
    assign o_clk = w_out; //feedback
    
    nand g0(w0,w_out,run);
   
    not g1(w1,w0);
    not g2(w2,w1);
    not g3(w3,w2);
    not g4(w4,w3);
    not g5(w5,w4);
    not g6(w_out,w5);
    
    
    nco stage1(.in(w0),.en(en_col0),.out(w1) );
    nco stage2(.in(w1),.en(en_col1),.out(w2) );
    nco stage3(.in(w2),.en(en_col2),.out(w3) );
    nco stage4(.in(w3),.en(en_col3),.out(w4) );
    nco stage5(.in(w4),.en(en_col4),.out(w5) );
    nco stage6(.in(w5),.en(en_col5),.out(w_out) );

endmodule

