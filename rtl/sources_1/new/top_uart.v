`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 25.02.2026 14:14:33
// Design Name: 
// Module Name: top_uart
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


module top_uart #(parameter CLKS_PER_BIT = 10415)(
    input  clk,
    input  rst,
    input  serial_in,    
    output wire unlock   
);
    wire [7:0]rx_data;
    wire         valid;
    wire [31:0]  password;
    wire         buf_done;
    wire         match;
    wire         clr;
    uart_rx #(.CLKS_PER_BIT(CLKS_PER_BIT)) uart_inst (
        .clk(clk),
        .rst(rst),
        .rx(serial_in),
        .data_out(rx_data),
        .valid (valid)
    );
    pswd_buffer buf_inst (
        .clk(clk),
        .reset(rst),
        .done (buf_done),
        .data_out(rx_data),
        .password(password),
        .rx_done(valid),
        .clr(clr)
    );
    comparator comp_inst (
       .clk(clk),
        .rst(rst),
        .rx_done(buf_done),
        .data_out(password),
        .match(match)
    );
    pswd_fsm fsm_inst (
        .clk(clk),
        .reset(rst), 
        .rx_done(valid),
        .buf_done(buf_done),
        .clr(clr)
    );
      output_control out_inst (
     .clk(clk),
     .reset(rst),
    .match(match),
   .unlock(unlock)
    );
endmodule
