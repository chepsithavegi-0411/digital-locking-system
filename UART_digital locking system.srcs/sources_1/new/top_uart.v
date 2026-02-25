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


module top_uart(
    input  clk,
    input  rst,
    input  serial_in,    
    output wire unlock   
);
    wire [7:0]   rx;
    wire         valid;
    wire [31:0]  pass;
    wire         buf_done;
    wire         match;
    wire         mismatch;
    wire         clr_buf;

    
    uart_rx #(.CLKS_PER_BIT(10415)) uart_inst (
        .clk(clk),
        .rst(rst),
        .rx(serial_in),
        .data_out(rx),
        .valid (valid)
    );
    pswd_buffer buf_inst (
        .clk(clk),
        .rst(rst),
        .valid (valid),
        .data_out(rx),
        .password(pass),
        .done(buf_done),
        .clear(clr_buf)
    );
    comparator comp_inst (
        .clk(clk),
        .rst(rst),
        .rx_done(buf_done),
        .data_out(pass),
        .unlock(match),
        .wrong(mismatch)
    );
    pswd_fsm fsm_inst (
        .clk(clk),
        .rst(rst),
        .wrong(mismatch),
        .rx_done(buf_done),
        .unlock(match),
        .clr(clr_buf)
    );
      output_control out_inst (
        .clk(clk),
        .reset(rst),
        .match(match),
        .unlock(unlock)
    );
endmodule
