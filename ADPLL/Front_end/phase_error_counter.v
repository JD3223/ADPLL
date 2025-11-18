`timescale 1ns / 1ps

module phase_error_counter(
    input update,
    input eventn,
  //  input osci_clk,

    input reset,
        
    output [3:0] phase_error
    );
   
    wire w_osci_clk;
    
//    assign w_osci_clk = osci_clk;
    
    wire [2:0] w_o_count_1;
    wire [2:0] w_o_count_2;
   
//    assign  i_count  = w_o_count_1;
//    assign  i_count_2  = w_o_count_2;
    //instatiation of osci_clock
    
    
   ring_oscillator r(.q(1),.f_ring(w_osci_clk));
    
   
    // Instantiate the first counter
    counter counter1 (
        .update(update),
        .eventn(eventn),
        .osci_clk(w_osci_clk),
        .reset(reset),
        .o_count(w_o_count_1)
    );
    
    // Instantiate the second counter with inverted osci_clk
    counter counter2 (
        .update(update),
        .eventn(eventn),
        .osci_clk(~w_osci_clk),
        .reset(reset),
        .o_count(w_o_count_2 )
        );
    
   
    counter_adder adder (
        .count_1_op(w_o_count_1),
        .count_2_op(w_o_count_2),
        .adder_out(phase_error)
    );
    
endmodule
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


