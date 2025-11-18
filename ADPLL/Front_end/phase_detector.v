`timescale 1ns / 1ps


  module phase_detector( ref_clk, clk, reset, up, down, up_down, Event, update );
  
    input ref_clk;
    input clk;
    input reset;
    
  //  output up;
  //  output down;
    output up_down;
    output Event;
    output update;
    
    wire out0;
    wire out1;
    wire out2;
    wire out3;
    wire out4;
    wire out5;
    wire out6;
    output up;
    wire out8;
    wire out9;
    wire out10;
    wire out11;
    output down;
    wire out13;
    wire out14;
    wire out15;
    wire out16;
    wire out17;
    wire out18;
    wire out20;
    wire out21;
    wire out22;
    wire out23;
    wire out24;
    wire out25;
    wire out26;
    wire out27;
    wire out28;
    wire out29;
    wire out30;
    
    nand n1  ( out0,    ref_clk, out6  );  
    nand n2  ( out1,    out0,    out2  );
    nand n3  ( out2,    out1,    out10 );
    nand n4  ( out3,    out4,    out10 );
    nand n5  ( out4,    out3,    out5  );
    nand n6  ( out5,    out11,   clk   );
    nand n7  ( out6,    out0,    out1, out10 );
    nand n8  ( out8,    out1,    out0, out5, out4 );
    nand n9  ( out11,   out10,   out4, out5  );
    nand n10 ( out9,    out8,    reset );
    nand n11 ( out13,   out14,   up  );
    nand n12 ( out14,   down,   out13 );
    nand n13 ( up_down, out13,   out20 );
    nand n14 ( out20,   out21,   out14 );
    nand n15 ( out17,   out15,   down );
    nand n16 ( out18,   up,    out16 );
    nand n17 ( Event,   out17,   out18 );    
    
    not a1 ( down, out11 );
    not a2 ( out10, out9  );
    not a3 ( up,  out6  );
    not a4 ( down, up  );
    not a5 ( out16, down );
    
    nand n18 ( out21,  up, down);
    not  b1  ( out22,  out21 );
    not  b2  ( out23,  out22 );
    not  b3  ( out24,  out23 );
    not  b4  ( out25,  out24 );
    not  b5  ( out26,  out25 );
    not  b6  ( out27,  out26 );
    not  b7  ( out28,  out27 );
    not  b8  ( out29,  out28 );
    not  b9  ( out30,  out29 );
    not  b10 ( update, out30 );
    
    
  endmodule
