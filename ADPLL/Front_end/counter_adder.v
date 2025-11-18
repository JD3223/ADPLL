




module counter_adder(
    input [2:0] count_1_op,
    input [2:0] count_2_op,
    
    output [3:0] adder_out
    );
    
    assign adder_out = count_1_op + count_2_op;
    
endmodule
