`timescale 1ns / 1ps


module adpll(
    input i_clk,
    output o_clk,
    input rst
    );
    
    wire w_event;
    wire w_update;
    wire w_up_down;     
    
    wire w_reset;
    wire w_ref_clk;
    wire w_div_clk;
    
    wire [3:0] w_phase_error;
    
    wire [20:0] w_a;
    wire [20:0] w_b;
    wire [20:0] w_c;
    wire [20:0] w_d;
    wire [20:0] w_e;
    wire [20:0] w_f;
    
    wire in1;
    wire in2;
    wire in3;
    wire in4;
    wire in5;
    wire in6;
    
    wire w_nco_clk;
    
    wire buf_clk;
    
   // combinational assignment logic
     assign w_reset = rst; 
     assign w_ref_clk = i_clk;
     assign o_clk = buf_clk;  
     
     buf ( buf_clk, w_nco_clk  );     
    
    
    phase_detector phase_detector_inst(
     .ref_clk( w_ref_clk ),
     .clk( w_div_clk ),
     .reset( w_reset ),
     .up(),
     .down(),
     .up_down( w_up_down ),
     .Event( w_event ),
     .update( w_update ) 
     );
     
     
    phase_error_counter phase_error_counter_inst(
     .update( w_update ),
     .eventn( w_event ),
     .reset( w_reset ),  
     .phase_error( w_phase_error )
    );
     
     
    recursive_filter recursive_filter_inst( 
      .up_down( w_up_down ),
      .clk( w_update ), 
      .rst( w_reset ),
      .w_out({ in1, in2, in3, in4, in5, in6 }),
      .tdc_count_val( w_phase_error )
     );
    
      
     decoder decoder_inst( 
      .in1 ( in1 ),
      .in2 ( in2 ), 
      .in3 ( in3 ), 
      .in4 ( in4 ), 
      .in5 ( in5 ), 
      .in6 ( in6 ), 
      .out1( w_a ), 
      .out2( w_b ), 
      .out3( w_c ), 
      .out4( w_d ), 
      .out5( w_e ), 
      .out6( w_f )
     );
     
     
     nco_top nco_top_inst(
      .run( 1'b1 ),
      .en_col0( w_a ),
      .en_col1( w_b ),
      .en_col2( w_c ),
      .en_col3( w_d ),
      .en_col4( w_e ),
      .en_col5( w_f ),
      .o_clk  ( w_nco_clk )
    );
    
    
    div div_inst(
      .clk  ( buf_clk ),
      .rst  ( w_reset ),
      .d_out( w_div_clk )
    );
    
    
    
    
endmodule
