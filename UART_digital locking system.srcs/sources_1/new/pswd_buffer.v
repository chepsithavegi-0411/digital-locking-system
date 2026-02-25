`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 23.02.2026 10:54:02
// Design Name: 
// Module Name: pswd_buffer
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


module pswd_buffer(
input valid ,clk,rst, clear,
input [7:0]data_out,
output reg [31:0]password,
output reg done
    );
    reg [1:0]index;
    always @(posedge clk)
begin
    if (rst) begin
        password <= 0;
        index    <= 0;
        done     <= 1'b0;
    end

    else if (clear) begin
        password <= 0;
        index    <= 0;
        done     <= 1'b0;
    end

    else begin
        done <= 1'b0;   
        
            if (index == 3)
                done <= 1'b1;
                
        if (valid) begin
            password <= {password[23:0], data_out};
            index <= index + 1;

        end
    end
end

endmodule
