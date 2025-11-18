`timescale 1ns / 1ps

module tri_inverter(

input in ,
input en ,
output out
    );
    
  
    assign out = (en==1)? (~in) : (1'bz);
        
endmodule
