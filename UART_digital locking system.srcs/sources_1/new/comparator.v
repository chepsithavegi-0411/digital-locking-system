module comparator(
input clk,rst,rx_done,
input [31:0]data_out,
output reg unlock,wrong
);

 parameter [31:0]pass = 32'h01090805; 
 
 always@(posedge clk or posedge rst)
 begin 
 if(rst)
 begin
 wrong <= 0;
 unlock <= 0;
 end 
 else
 begin
  wrong <= 0;
 unlock <= 0;
 
 if(rx_done)
 begin
 if(data_out == pass)
 unlock <= 1;
 else 
 wrong <=1;
 end 
 end

end






endmodule