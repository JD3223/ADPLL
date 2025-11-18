`timescale 1ns / 1ps


  module decoder( in1, in2, in3, in4, in5, in6, out1, out2, out3, out4, out5, out6 );
    
  //  The vector C is all ones for W=0
  //  and all zeros for W=125 to 127. For W<126,
  //  the number of zeros in C is equal to W
  
  input in1;
  input in2;
  input in3;
  input in4;
  input in5;
  input in6;
  
  output [20:0] out1;
  output [20:0] out2;
  output [20:0] out3;
  output [20:0] out4;
  output [20:0] out5;
  output [20:0] out6;
  
  reg [20:0] a;
  reg [20:0] b;
  reg [20:0] c;
  reg [20:0] d;
  reg [20:0] e;
  reg [20:0] f;
  
  assign out1 = a;
  assign out2 = b;
  assign out3 = c;
  assign out4 = d;
  assign out5 = e;
  assign out6 = f; 
  
  always @( * ) begin
  
        case ( { in1, in2, in3, in4, in5, in6 } ) 
      
        6'd0   : begin    a = 21'h1FFFFF;    b = 21'h1FFFFF;    c = 21'h1FFFFF;    d = 21'h1FFFFF;    e = 21'h1FFFFF;    f = 21'h1FFFFF;    end
        6'd1   : begin    a = 21'h0FFFFF;    b = 21'h1FFFFF;    c = 21'h1FFFFF;    d = 21'h1FFFFF;    e = 21'h1FFFFF;    f = 21'h1FFFFF;    end
        6'd2   : begin    a = 21'h0FFFFF;    b = 21'h0FFFFF;    c = 21'h1FFFFF;    d = 21'h1FFFFF;    e = 21'h1FFFFF;    f = 21'h1FFFFF;    end
        6'd3   : begin    a = 21'h0FFFFF;    b = 21'h0FFFFF;    c = 21'h0FFFFF;    d = 21'h1FFFFF;    e = 21'h1FFFFF;    f = 21'h1FFFFF;    end
        6'd4   : begin    a = 21'h0FFFFF;    b = 21'h0FFFFF;    c = 21'h0FFFFF;    d = 21'h0FFFFF;    e = 21'h1FFFFF;    f = 21'h1FFFFF;    end
        6'd5   : begin    a = 21'h0FFFFF;    b = 21'h0FFFFF;    c = 21'h0FFFFF;    d = 21'h0FFFFF;    e = 21'h0FFFFF;    f = 21'h1FFFFF;    end
        6'd6   : begin    a = 21'h0FFFFF;    b = 21'h0FFFFF;    c = 21'h0FFFFF;    d = 21'h0FFFFF;    e = 21'h0FFFFF;    f = 21'h0FFFFF;    end
        6'd7   : begin    a = 21'h07FFFF;    b = 21'h0FFFFF;    c = 21'h0FFFFF;    d = 21'h0FFFFF;    e = 21'h0FFFFF;    f = 21'h0FFFFF;    end
        6'd8   : begin    a = 21'h07FFFF;    b = 21'h07FFFF;    c = 21'h0FFFFF;    d = 21'h0FFFFF;    e = 21'h0FFFFF;    f = 21'h0FFFFF;    end
        6'd9   : begin    a = 21'h07FFFF;    b = 21'h07FFFF;    c = 21'h07FFFF;    d = 21'h0FFFFF;    e = 21'h0FFFFF;    f = 21'h0FFFFF;    end
        6'd10  : begin    a = 21'h07FFFF;    b = 21'h07FFFF;    c = 21'h07FFFF;    d = 21'h07FFFF;    e = 21'h0FFFFF;    f = 21'h0FFFFF;    end
        6'd11  : begin    a = 21'h07FFFF;    b = 21'h07FFFF;    c = 21'h07FFFF;    d = 21'h07FFFF;    e = 21'h07FFFF;    f = 21'h0FFFFF;    end
        6'd12  : begin    a = 21'h07FFFF;    b = 21'h07FFFF;    c = 21'h07FFFF;    d = 21'h07FFFF;    e = 21'h07FFFF;    f = 21'h07FFFF;    end
        6'd13  : begin    a = 21'h03FFFF;    b = 21'h07FFFF;    c = 21'h07FFFF;    d = 21'h07FFFF;    e = 21'h07FFFF;    f = 21'h07FFFF;    end
        6'd14  : begin    a = 21'h03FFFF;    b = 21'h03FFFF;    c = 21'h07FFFF;    d = 21'h07FFFF;    e = 21'h07FFFF;    f = 21'h07FFFF;    end
        6'd15  : begin    a = 21'h03FFFF;    b = 21'h03FFFF;    c = 21'h03FFFF;    d = 21'h07FFFF;    e = 21'h07FFFF;    f = 21'h07FFFF;    end
        6'd16  : begin    a = 21'h03FFFF;    b = 21'h03FFFF;    c = 21'h03FFFF;    d = 21'h03FFFF;    e = 21'h07FFFF;    f = 21'h07FFFF;    end
        6'd17  : begin    a = 21'h03FFFF;    b = 21'h03FFFF;    c = 21'h03FFFF;    d = 21'h03FFFF;    e = 21'h03FFFF;    f = 21'h07FFFF;    end
        6'd18  : begin    a = 21'h03FFFF;    b = 21'h03FFFF;    c = 21'h03FFFF;    d = 21'h03FFFF;    e = 21'h03FFFF;    f = 21'h03FFFF;    end
        6'd19  : begin    a = 21'h01FFFF;    b = 21'h03FFFF;    c = 21'h03FFFF;    d = 21'h03FFFF;    e = 21'h03FFFF;    f = 21'h03FFFF;    end
        6'd20  : begin    a = 21'h01FFFF;    b = 21'h01FFFF;    c = 21'h03FFFF;    d = 21'h03FFFF;    e = 21'h03FFFF;    f = 21'h03FFFF;    end
        6'd21  : begin    a = 21'h01FFFF;    b = 21'h01FFFF;    c = 21'h01FFFF;    d = 21'h03FFFF;    e = 21'h03FFFF;    f = 21'h03FFFF;    end
        6'd22  : begin    a = 21'h01FFFF;    b = 21'h01FFFF;    c = 21'h01FFFF;    d = 21'h01FFFF;    e = 21'h03FFFF;    f = 21'h03FFFF;    end
        6'd23  : begin    a = 21'h01FFFF;    b = 21'h01FFFF;    c = 21'h01FFFF;    d = 21'h01FFFF;    e = 21'h01FFFF;    f = 21'h03FFFF;    end
        6'd24  : begin    a = 21'h01FFFF;    b = 21'h01FFFF;    c = 21'h01FFFF;    d = 21'h01FFFF;    e = 21'h01FFFF;    f = 21'h01FFFF;    end
        6'd25  : begin    a = 21'h00FFFF;    b = 21'h01FFFF;    c = 21'h01FFFF;    d = 21'h01FFFF;    e = 21'h01FFFF;    f = 21'h01FFFF;    end
        6'd26  : begin    a = 21'h00FFFF;    b = 21'h00FFFF;    c = 21'h01FFFF;    d = 21'h01FFFF;    e = 21'h01FFFF;    f = 21'h01FFFF;    end
        6'd27  : begin    a = 21'h00FFFF;    b = 21'h00FFFF;    c = 21'h00FFFF;    d = 21'h01FFFF;    e = 21'h01FFFF;    f = 21'h01FFFF;    end
        6'd28  : begin    a = 21'h00FFFF;    b = 21'h00FFFF;    c = 21'h00FFFF;    d = 21'h00FFFF;    e = 21'h01FFFF;    f = 21'h01FFFF;    end
        6'd29  : begin    a = 21'h00FFFF;    b = 21'h00FFFF;    c = 21'h00FFFF;    d = 21'h00FFFF;    e = 21'h00FFFF;    f = 21'h01FFFF;    end
        6'd30  : begin    a = 21'h00FFFF;    b = 21'h00FFFF;    c = 21'h00FFFF;    d = 21'h00FFFF;    e = 21'h00FFFF;    f = 21'h00FFFF;    end
        6'd31  : begin    a = 21'h007FFF;    b = 21'h00FFFF;    c = 21'h00FFFF;    d = 21'h00FFFF;    e = 21'h00FFFF;    f = 21'h00FFFF;    end
        6'd32  : begin    a = 21'h007FFF;    b = 21'h007FFF;    c = 21'h00FFFF;    d = 21'h00FFFF;    e = 21'h00FFFF;    f = 21'h00FFFF;    end
        6'd33  : begin    a = 21'h007FFF;    b = 21'h007FFF;    c = 21'h007FFF;    d = 21'h00FFFF;    e = 21'h00FFFF;    f = 21'h00FFFF;    end
        6'd34  : begin    a = 21'h007FFF;    b = 21'h007FFF;    c = 21'h007FFF;    d = 21'h007FFF;    e = 21'h00FFFF;    f = 21'h00FFFF;    end
        6'd35  : begin    a = 21'h007FFF;    b = 21'h007FFF;    c = 21'h007FFF;    d = 21'h007FFF;    e = 21'h007FFF;    f = 21'h00FFFF;    end
        6'd36  : begin    a = 21'h007FFF;    b = 21'h007FFF;    c = 21'h007FFF;    d = 21'h007FFF;    e = 21'h007FFF;    f = 21'h007FFF;    end
        6'd37  : begin    a = 21'h003FFF;    b = 21'h007FFF;    c = 21'h007FFF;    d = 21'h007FFF;    e = 21'h007FFF;    f = 21'h007FFF;    end
        6'd38  : begin    a = 21'h003FFF;    b = 21'h003FFF;    c = 21'h007FFF;    d = 21'h007FFF;    e = 21'h007FFF;    f = 21'h007FFF;    end
        6'd39  : begin    a = 21'h003FFF;    b = 21'h003FFF;    c = 21'h003FFF;    d = 21'h007FFF;    e = 21'h007FFF;    f = 21'h007FFF;    end
        6'd40  : begin    a = 21'h003FFF;    b = 21'h003FFF;    c = 21'h003FFF;    d = 21'h003FFF;    e = 21'h007FFF;    f = 21'h007FFF;    end
        6'd41  : begin    a = 21'h003FFF;    b = 21'h003FFF;    c = 21'h003FFF;    d = 21'h003FFF;    e = 21'h003FFF;    f = 21'h007FFF;    end
        6'd42  : begin    a = 21'h003FFF;    b = 21'h003FFF;    c = 21'h003FFF;    d = 21'h003FFF;    e = 21'h003FFF;    f = 21'h003FFF;    end
        6'd43  : begin    a = 21'h001FFF;    b = 21'h003FFF;    c = 21'h003FFF;    d = 21'h003FFF;    e = 21'h003FFF;    f = 21'h003FFF;    end
        6'd44  : begin    a = 21'h001FFF;    b = 21'h001FFF;    c = 21'h003FFF;    d = 21'h003FFF;    e = 21'h003FFF;    f = 21'h003FFF;    end
        6'd45  : begin    a = 21'h001FFF;    b = 21'h001FFF;    c = 21'h001FFF;    d = 21'h003FFF;    e = 21'h003FFF;    f = 21'h003FFF;    end
        6'd46  : begin    a = 21'h001FFF;    b = 21'h001FFF;    c = 21'h001FFF;    d = 21'h001FFF;    e = 21'h003FFF;    f = 21'h003FFF;    end
        6'd47  : begin    a = 21'h001FFF;    b = 21'h001FFF;    c = 21'h001FFF;    d = 21'h001FFF;    e = 21'h001FFF;    f = 21'h003FFF;    end
        6'd48  : begin    a = 21'h001FFF;    b = 21'h001FFF;    c = 21'h001FFF;    d = 21'h001FFF;    e = 21'h001FFF;    f = 21'h001FFF;    end
        6'd49  : begin    a = 21'h000FFF;    b = 21'h001FFF;    c = 21'h001FFF;    d = 21'h001FFF;    e = 21'h001FFF;    f = 21'h001FFF;    end
        6'd50  : begin    a = 21'h000FFF;    b = 21'h000FFF;    c = 21'h001FFF;    d = 21'h001FFF;    e = 21'h001FFF;    f = 21'h001FFF;    end
        6'd51  : begin    a = 21'h000FFF;    b = 21'h000FFF;    c = 21'h000FFF;    d = 21'h001FFF;    e = 21'h001FFF;    f = 21'h001FFF;    end
        6'd52  : begin    a = 21'h000FFF;    b = 21'h000FFF;    c = 21'h000FFF;    d = 21'h000FFF;    e = 21'h001FFF;    f = 21'h001FFF;    end
        6'd53  : begin    a = 21'h000FFF;    b = 21'h000FFF;    c = 21'h000FFF;    d = 21'h000FFF;    e = 21'h000FFF;    f = 21'h001FFF;    end
        6'd54  : begin    a = 21'h000FFF;    b = 21'h000FFF;    c = 21'h000FFF;    d = 21'h000FFF;    e = 21'h000FFF;    f = 21'h000FFF;    end
        6'd55  : begin    a = 21'h0007FF;    b = 21'h000FFF;    c = 21'h000FFF;    d = 21'h000FFF;    e = 21'h000FFF;    f = 21'h000FFF;    end
        6'd56  : begin    a = 21'h0007FF;    b = 21'h0007FF;    c = 21'h000FFF;    d = 21'h000FFF;    e = 21'h000FFF;    f = 21'h000FFF;    end
        6'd57  : begin    a = 21'h0007FF;    b = 21'h0007FF;    c = 21'h0007FF;    d = 21'h000FFF;    e = 21'h000FFF;    f = 21'h000FFF;    end
        6'd58  : begin    a = 21'h0007FF;    b = 21'h0007FF;    c = 21'h0007FF;    d = 21'h0007FF;    e = 21'h000FFF;    f = 21'h000FFF;    end
        6'd59  : begin    a = 21'h0007FF;    b = 21'h0007FF;    c = 21'h0007FF;    d = 21'h0007FF;    e = 21'h0007FF;    f = 21'h000FFF;    end
        6'd60  : begin    a = 21'h0007FF;    b = 21'h0007FF;    c = 21'h0007FF;    d = 21'h0007FF;    e = 21'h0007FF;    f = 21'h0007FF;    end
        6'd61  : begin    a = 21'h0003FF;    b = 21'h0007FF;    c = 21'h0007FF;    d = 21'h0007FF;    e = 21'h0007FF;    f = 21'h0007FF;    end
        6'd62  : begin    a = 21'h0003FF;    b = 21'h0003FF;    c = 21'h0007FF;    d = 21'h0007FF;    e = 21'h0007FF;    f = 21'h0007FF;    end
        6'd63  : begin    a = 21'h0003FF;    b = 21'h0003FF;    c = 21'h0003FF;    d = 21'h0007FF;    e = 21'h0007FF;    f = 21'h0007FF;    end
        6'd64  : begin    a = 21'h0003FF;    b = 21'h0003FF;    c = 21'h0003FF;    d = 21'h0003FF;    e = 21'h0007FF;    f = 21'h0007FF;    end
        6'd65  : begin    a = 21'h0003FF;    b = 21'h0003FF;    c = 21'h0003FF;    d = 21'h0003FF;    e = 21'h0003FF;    f = 21'h0007FF;    end
        6'd66  : begin    a = 21'h0003FF;    b = 21'h0003FF;    c = 21'h0003FF;    d = 21'h0003FF;    e = 21'h0003FF;    f = 21'h0003FF;    end
        6'd67  : begin    a = 21'h0001FF;    b = 21'h0003FF;    c = 21'h0003FF;    d = 21'h0003FF;    e = 21'h0003FF;    f = 21'h0003FF;    end
        6'd68  : begin    a = 21'h0001FF;    b = 21'h0001FF;    c = 21'h0003FF;    d = 21'h0003FF;    e = 21'h0003FF;    f = 21'h0003FF;    end
        6'd69  : begin    a = 21'h0001FF;    b = 21'h0001FF;    c = 21'h0001FF;    d = 21'h0003FF;    e = 21'h0003FF;    f = 21'h0003FF;    end
        6'd70  : begin    a = 21'h0001FF;    b = 21'h0001FF;    c = 21'h0001FF;    d = 21'h0001FF;    e = 21'h0003FF;    f = 21'h0003FF;    end
        6'd71  : begin    a = 21'h0001FF;    b = 21'h0001FF;    c = 21'h0001FF;    d = 21'h0001FF;    e = 21'h0001FF;    f = 21'h0003FF;    end
        6'd72  : begin    a = 21'h0001FF;    b = 21'h0001FF;    c = 21'h0001FF;    d = 21'h0001FF;    e = 21'h0001FF;    f = 21'h0001FF;    end
        6'd73  : begin    a = 21'h0000FF;    b = 21'h0001FF;    c = 21'h0001FF;    d = 21'h0001FF;    e = 21'h0001FF;    f = 21'h0001FF;    end
        6'd74  : begin    a = 21'h0000FF;    b = 21'h0000FF;    c = 21'h0001FF;    d = 21'h0001FF;    e = 21'h0001FF;    f = 21'h0001FF;    end
        6'd75  : begin    a = 21'h0000FF;    b = 21'h0000FF;    c = 21'h0000FF;    d = 21'h0001FF;    e = 21'h0001FF;    f = 21'h0001FF;    end
        6'd76  : begin    a = 21'h0000FF;    b = 21'h0000FF;    c = 21'h0000FF;    d = 21'h0000FF;    e = 21'h0001FF;    f = 21'h0001FF;    end
        6'd77  : begin    a = 21'h0000FF;    b = 21'h0000FF;    c = 21'h0000FF;    d = 21'h0000FF;    e = 21'h0000FF;    f = 21'h0001FF;    end
        6'd78  : begin    a = 21'h0000FF;    b = 21'h0000FF;    c = 21'h0000FF;    d = 21'h0000FF;    e = 21'h0000FF;    f = 21'h0000FF;    end
        6'd79  : begin    a = 21'h00007F;    b = 21'h0000FF;    c = 21'h0000FF;    d = 21'h0000FF;    e = 21'h0000FF;    f = 21'h0000FF;    end
        6'd80  : begin    a = 21'h00007F;    b = 21'h00007F;    c = 21'h0000FF;    d = 21'h0000FF;    e = 21'h0000FF;    f = 21'h0000FF;    end
        6'd81  : begin    a = 21'h00007F;    b = 21'h00007F;    c = 21'h00007F;    d = 21'h0000FF;    e = 21'h0000FF;    f = 21'h0000FF;    end
        6'd82  : begin    a = 21'h00007F;    b = 21'h00007F;    c = 21'h00007F;    d = 21'h00007F;    e = 21'h0000FF;    f = 21'h0000FF;    end
        6'd83  : begin    a = 21'h00007F;    b = 21'h00007F;    c = 21'h00007F;    d = 21'h00007F;    e = 21'h00007F;    f = 21'h0000FF;    end
        6'd84  : begin    a = 21'h00007F;    b = 21'h00007F;    c = 21'h00007F;    d = 21'h00007F;    e = 21'h00007F;    f = 21'h00007F;    end
        6'd85  : begin    a = 21'h00003F;    b = 21'h00007F;    c = 21'h00007F;    d = 21'h00007F;    e = 21'h00007F;    f = 21'h00007F;    end
        6'd86  : begin    a = 21'h00003F;    b = 21'h00003F;    c = 21'h00007F;    d = 21'h00007F;    e = 21'h00007F;    f = 21'h00007F;    end
        6'd87  : begin    a = 21'h00003F;    b = 21'h00003F;    c = 21'h00003F;    d = 21'h00007F;    e = 21'h00007F;    f = 21'h00007F;    end
        6'd88  : begin    a = 21'h00003F;    b = 21'h00003F;    c = 21'h00003F;    d = 21'h00003F;    e = 21'h00007F;    f = 21'h00007F;    end
        6'd89  : begin    a = 21'h00003F;    b = 21'h00003F;    c = 21'h00003F;    d = 21'h00003F;    e = 21'h00003F;    f = 21'h00007F;    end
        6'd90  : begin    a = 21'h00003F;    b = 21'h00003F;    c = 21'h00003F;    d = 21'h00003F;    e = 21'h00003F;    f = 21'h00003F;    end
        6'd91  : begin    a = 21'h00001F;    b = 21'h00003F;    c = 21'h00003F;    d = 21'h00003F;    e = 21'h00003F;    f = 21'h00003F;    end
        6'd92  : begin    a = 21'h00001F;    b = 21'h00001F;    c = 21'h00003F;    d = 21'h00003F;    e = 21'h00003F;    f = 21'h00003F;    end
        6'd93  : begin    a = 21'h00001F;    b = 21'h00001F;    c = 21'h00001F;    d = 21'h00003F;    e = 21'h00003F;    f = 21'h00003F;    end
        6'd94  : begin    a = 21'h00001F;    b = 21'h00001F;    c = 21'h00001F;    d = 21'h00001F;    e = 21'h00003F;    f = 21'h00003F;    end
        6'd95  : begin    a = 21'h00001F;    b = 21'h00001F;    c = 21'h00001F;    d = 21'h00001F;    e = 21'h00001F;    f = 21'h00003F;    end
        6'd96  : begin    a = 21'h00001F;    b = 21'h00001F;    c = 21'h00001F;    d = 21'h00001F;    e = 21'h00001F;    f = 21'h00001F;    end
        6'd97  : begin    a = 21'h00000F;    b = 21'h00001F;    c = 21'h00001F;    d = 21'h00001F;    e = 21'h00001F;    f = 21'h00001F;    end
        6'd98  : begin    a = 21'h00000F;    b = 21'h00000F;    c = 21'h00001F;    d = 21'h00001F;    e = 21'h00001F;    f = 21'h00001F;    end
        6'd99  : begin    a = 21'h00000F;    b = 21'h00000F;    c = 21'h00000F;    d = 21'h00001F;    e = 21'h00001F;    f = 21'h00001F;    end
        6'd100 : begin    a = 21'h00000F;    b = 21'h00000F;    c = 21'h00000F;    d = 21'h00000F;    e = 21'h00001F;    f = 21'h00001F;    end
        6'd101 : begin    a = 21'h00000F;    b = 21'h00000F;    c = 21'h00000F;    d = 21'h00000F;    e = 21'h00000F;    f = 21'h00001F;    end
        6'd102 : begin    a = 21'h00000F;    b = 21'h00000F;    c = 21'h00000F;    d = 21'h00000F;    e = 21'h00000F;    f = 21'h00000F;    end
        6'd103 : begin    a = 21'h000007;    b = 21'h00000F;    c = 21'h00000F;    d = 21'h00000F;    e = 21'h00000F;    f = 21'h00000F;    end
        6'd104 : begin    a = 21'h000007;    b = 21'h000007;    c = 21'h00000F;    d = 21'h00000F;    e = 21'h00000F;    f = 21'h00000F;    end
        6'd105 : begin    a = 21'h000007;    b = 21'h000007;    c = 21'h000007;    d = 21'h00000F;    e = 21'h00000F;    f = 21'h00000F;    end
        6'd106 : begin    a = 21'h000007;    b = 21'h000007;    c = 21'h000007;    d = 21'h000007;    e = 21'h00000F;    f = 21'h00000F;    end
        6'd107 : begin    a = 21'h000007;    b = 21'h000007;    c = 21'h000007;    d = 21'h000007;    e = 21'h000007;    f = 21'h00000F;    end
        6'd108 : begin    a = 21'h000007;    b = 21'h000007;    c = 21'h000007;    d = 21'h000007;    e = 21'h000007;    f = 21'h000007;    end
        6'd109 : begin    a = 21'h000003;    b = 21'h000007;    c = 21'h000007;    d = 21'h000007;    e = 21'h000007;    f = 21'h000007;    end
        6'd110 : begin    a = 21'h000003;    b = 21'h000003;    c = 21'h000007;    d = 21'h000007;    e = 21'h000007;    f = 21'h000007;    end
        6'd111 : begin    a = 21'h000003;    b = 21'h000003;    c = 21'h000003;    d = 21'h000007;    e = 21'h000007;    f = 21'h000007;    end
        6'd112 : begin    a = 21'h000003;    b = 21'h000003;    c = 21'h000003;    d = 21'h000003;    e = 21'h000007;    f = 21'h000007;    end
        6'd113 : begin    a = 21'h000003;    b = 21'h000003;    c = 21'h000003;    d = 21'h000003;    e = 21'h000003;    f = 21'h000007;    end
        6'd114 : begin    a = 21'h000003;    b = 21'h000003;    c = 21'h000003;    d = 21'h000003;    e = 21'h000003;    f = 21'h000003;    end
        6'd115 : begin    a = 21'h000001;    b = 21'h000003;    c = 21'h000003;    d = 21'h000003;    e = 21'h000003;    f = 21'h000003;    end
        6'd116 : begin    a = 21'h000001;    b = 21'h000001;    c = 21'h000003;    d = 21'h000003;    e = 21'h000003;    f = 21'h000003;    end
        6'd117 : begin    a = 21'h000001;    b = 21'h000001;    c = 21'h000001;    d = 21'h000003;    e = 21'h000003;    f = 21'h000003;    end
        6'd118 : begin    a = 21'h000001;    b = 21'h000001;    c = 21'h000001;    d = 21'h000001;    e = 21'h000003;    f = 21'h000003;    end
        6'd119 : begin    a = 21'h000001;    b = 21'h000001;    c = 21'h000001;    d = 21'h000001;    e = 21'h000001;    f = 21'h000003;    end
        6'd120 : begin    a = 21'h000001;    b = 21'h000001;    c = 21'h000001;    d = 21'h000001;    e = 21'h000001;    f = 21'h000001;    end
        6'd121 : begin    a = 21'h000000;    b = 21'h000001;    c = 21'h000001;    d = 21'h000001;    e = 21'h000001;    f = 21'h000001;    end
        6'd122 : begin    a = 21'h000000;    b = 21'h000000;    c = 21'h000001;    d = 21'h000001;    e = 21'h000001;    f = 21'h000001;    end
        6'd123 : begin    a = 21'h000000;    b = 21'h000000;    c = 21'h000000;    d = 21'h000001;    e = 21'h000001;    f = 21'h000001;    end
        6'd124 : begin    a = 21'h000000;    b = 21'h000000;    c = 21'h000000;    d = 21'h000000;    e = 21'h000001;    f = 21'h000001;    end
        6'd125 : begin    a = 21'h000000;    b = 21'h000000;    c = 21'h000000;    d = 21'h000000;    e = 21'h000000;    f = 21'h000001;    end
        6'd126 : begin    a = 21'h000000;    b = 21'h000000;    c = 21'h000000;    d = 21'h000000;    e = 21'h000000;    f = 21'h000000;    end
        6'd127 : begin    a = 21'h000000;    b = 21'h000000;    c = 21'h000000;    d = 21'h000000;    e = 21'h000000;    f = 21'h000000;    end
          
        endcase
  
        end
        endmodule
