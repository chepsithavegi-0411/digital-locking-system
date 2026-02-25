`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 22.02.2026 13:41:25
// Design Name: 
// Module Name: uart_rx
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


module uart_rx(
input  clk,rst,rx,
output reg [7:0]data_out,
output reg valid
    );
    reg [13:0] clk_count;

parameter CLKS_PER_BIT = 10415;
  localparam IDLE  = 0,
           START = 1,
           DATA  = 2,
           STOP  = 3,
           DONE  = 4;
reg [2:0] state;

  reg [2:0] bit_index;
reg [7:0] shift_reg;
    
    reg rx_sync1,rx_sync2;
    always@(posedge clk)
    begin
    rx_sync1 <= rx;
    rx_sync2 <= rx_sync1;
    end
    wire rx_sync = rx_sync2;
    
    reg rx_prev ;
    
    always@(posedge clk)rx_prev <= rx_sync;
    
    wire start_edge = rx_prev && !rx_sync;
    
  
    always @(posedge clk or posedge rst)
begin
if(rst)
begin
  rx_prev <= 1;
    state <= IDLE;
    valid <= 0;
    clk_count <= 0;
    bit_index <= 0;
    shift_reg  <= 0;
end
else
begin
    valid <= 0;
case(state)
IDLE:
begin
   
    if(start_edge)
    begin
        clk_count <= 0;
        state <= START;
    end
end

START:
begin
    if(clk_count == CLKS_PER_BIT/2)
    begin
        if(rx_sync == 0)
        begin
            clk_count <= 0;
            state <= DATA;
        end
        else
            state <= IDLE;
    end
    else
        clk_count <= clk_count + 1;
end

DATA:
begin
    if(clk_count == CLKS_PER_BIT-1)
    begin
        clk_count <= 0;
        shift_reg[bit_index] <= rx_sync;

        if(bit_index == 7)
        begin
            bit_index <= 0;
            state <= STOP;
        end
        else
            bit_index <= bit_index + 1;
    end
    else
        clk_count <= clk_count + 1;
end

STOP:
begin
    if(clk_count == CLKS_PER_BIT-1)
    begin
    clk_count <= 0;
    if(rx_sync == 1)
    begin
        data_out <= shift_reg;
        valid <= 1;
        end
        state <= DONE;
       
    end
    else
        clk_count <= clk_count + 1;
end

DONE:
begin
clk_count <= 0;
    state <= IDLE;
end

endcase
end
end
    
    
    
    
endmodule
