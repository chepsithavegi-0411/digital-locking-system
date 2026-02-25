`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 23.02.2026 10:51:28
// Design Name: 
// Module Name: pswd_fsm
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module pswd_fsm(
input rst,clk,rx_done,
input [7:0]data_out,
output reg unlock,wrong,clr
    );                  
    parameter [31:0]pass = 32'h01090805; 
    parameter IDLE = 2'd0, CHECK = 2'd1,OPEN=2'd2,ERROR =2'd3;
    reg [1:0] state, state_next;
    
    always@(posedge clk or posedge rst)
    begin
    if(rst)
    state <= IDLE;
    else
    state <= state_next;
    end
    always @(*)
begin
    case(state)

    IDLE:
        if(rx_done)
            state_next = CHECK;
        else
         state_next = IDLE;

    CHECK:
        if(data_out == pass)
           state_next = OPEN;
        else
            state_next = ERROR;

    OPEN:
       state_next = IDLE;

    ERROR:
        state_next = IDLE;

    default:
        state_next = IDLE;

    endcase
end

always@(posedge clk or posedge rst)
begin 
if(rst)
begin
clr <= 0;
wrong <= 0;
unlock <= 0;
end
else 
begin
clr <= 0;
wrong <= 0;
unlock <= 0;
case(state)
CHECK:
clr <= 1;
ERROR:
wrong <= 1;
OPEN:
unlock <= 1;

endcase
end

end
 
    
endmodule
