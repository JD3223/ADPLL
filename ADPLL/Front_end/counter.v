
module counter(
    input update,
    input eventn,
    input osci_clk,
    input reset,
    
       //only for checking the op not for sythesis
   
    output [2:0] o_count
    );
    
    reg [2:0] bus;
    reg [2:0] count;
    
    wire update_rst;
    wire update_clk;
    
    assign update_clk = update;
    assign update_rst = update;
    
    always @(posedge osci_clk)
     begin  ////check once (posedge osci_clk or negedge reset or posedge update_rst)
        if (update_rst || !reset) begin
            count <= 3'b000;
        end else if (eventn == 1'b1) begin
            count <= count + 3'b001;
        end
    end
    
    always @(posedge update_clk) begin          //(posedge update_clk or negedge reset)
        if (!reset ) 
        begin
            bus <= 3'b000;
        end 
        else 
        begin
            bus <= count ;
        end
    end
    assign o_count = bus;
endmodule

