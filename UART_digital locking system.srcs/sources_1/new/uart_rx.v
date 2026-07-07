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
    reg [13:0] clk_count;     // clk divider it counts till 10415 // Counts system clock cycles to determine when one UART bit period has elapsed

parameter CLKS_PER_BIT = 10415;  // clk frequency(50 Mhz) / baud rate(4800)
  localparam IDLE  = 3'd0,
           START = 3'd1,
           DATA  = 3'd2,
           STOP  = 3'd3,
           DONE  = 3'd4;
reg [2:0] state;

  reg [2:0] bit_index;
reg [7:0] shift_reg;
    
    reg rx_sync1,rx_sync2;  // to avoid metastability 
   always @(posedge clk or posedge rst)
begin
    if(rst) begin
        rx_sync1 <= 1; // ideal state should be high(1)
        rx_sync2 <= 1;
    end else begin
        rx_sync1 <= rx;
        rx_sync2 <= rx_sync1;    // Two-stage synchronizer to safely bring asynchronous RX into the clock domain
       // "A two-stage synchronizer gives the first flip-flop time to resolve metastability before the signal is used by downstream logic."
    end
end
    wire rx_sync = rx_sync2;
    
    reg rx_prev ;
    
    always@(posedge clk)rx_prev <= rx_sync;
    
    
    // Detect falling edge of RX to identify the beginning of a new UART frame
    wire start_edge = rx_prev && !rx_sync;  // making start_edge edgetriggered, it is for recieving bit if not edge triggered it will start recieving bits for every clkpulse 
    
  
    always @(posedge clk or posedge rst)
begin
if(rst)
begin
 rx_prev   <= 1;
    state <= IDLE;
    valid <= 0;
    clk_count <= 0;
    bit_index <= 0;
    shift_reg  <= 0;
    data_out <= 0;
end
else
begin
 rx_prev   <= rx_sync;
    valid <= 0;
case(state)
IDLE:
begin
   
    if(start_edge)
    begin
        clk_count <= 0;
        bit_index <=0;
        state <= START;
    end
end

START:
begin
    if(clk_count == CLKS_PER_BIT/2)
    begin
        if(rx_sync == 0)    // start bit is zero go to next state
        begin
            clk_count <= 0;     // reset count to 0 when state is changed
            state <= DATA;
        end
        else                   // strat bit is not 0 so go back to idle state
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
    if(rx_sync == 1)          // stop bit is 1
    begin
        data_out <= shift_reg;
        valid <= 1;
        end
        state <= DONE;
       
    end
    else
        clk_count <= clk_count + 1;
end
DONE: begin            // resetting the uart rx internal state to recieve next bit
    clk_count <= 0;
    bit_index <= 0;  
    state <= IDLE;
end

endcase
end
end
    
    
    
    
endmodule
