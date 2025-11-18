`timescale 1ns / 1ps


module nco(
     input in ,
     input[20:0] en ,
      output  out
     );
     wire  w_out;
     assign out = w_out;
     
     
     tri_inverter a0(in,en[0],w_out);
     tri_inverter a1(in,en[1],w_out);
     tri_inverter a2(in,en[2],w_out);
     tri_inverter a3(in,en[3],w_out);
     tri_inverter a4(in,en[4],w_out);
     tri_inverter a5(in,en[5],w_out);
     tri_inverter a6(in,en[6],w_out);
     tri_inverter a7(in,en[7],w_out);
     tri_inverter a8(in,en[8],w_out);
     tri_inverter a9(in,en[9],w_out);
     tri_inverter a10(in,en[10],w_out);
     tri_inverter a11(in,en[11],w_out);
     tri_inverter a12(in,en[12],w_out);
     tri_inverter a13(in,en[13],w_out);
     tri_inverter a14(in,en[14],w_out);
     tri_inverter a15(in,en[15],w_out);
     tri_inverter a16(in,en[16],w_out);
     tri_inverter a17(in,en[17],w_out);
     tri_inverter a18(in,en[18],w_out);
     tri_inverter a19(in,en[19],w_out);
     tri_inverter a20(in,en[20],w_out);
     

endmodule
