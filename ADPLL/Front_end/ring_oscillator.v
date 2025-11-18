`timescale 1ns / 1ps
module ring_oscillator(
    
    input q,
    output f_ring
    
);
    wire w1, w2, w3;
   
    wire w_f_ring;
    assign f_ring = w_f_ring;
 
// Connecting oneshot output to the ring oscillator
    and   g1(w1,q,w_f_ring);
    not  g2 (w2, w1);
    not g3 (w3, w2);
    not g4 (w_f_ring, w3);
   
endmodule
