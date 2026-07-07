module pswd_buffer(
    input clk,
    input reset,
    input rx_done,
    input [7:0] data_out,
    input clr,
    output reg [31:0] password,
    output reg done
);

reg [1:0] index; 

always @(posedge clk or posedge reset) begin
    if (reset) begin
        password <= 0;
        index <= 0;
        done <= 0;
    end 
    else if (clr) begin
        password <= 0;
        index <= 0;
        done <= 0;
    end 
    else if (rx_done) begin
        password <= {password[23:0], data_out};  // concatinating 3 digits with last digit
        
        if (index == 2'd3) begin
            done <= 1;     // 4th byte received
            index <= 0;    // reset for next cycle
        end 
        else begin
            index <= index + 1;
            done <= 0;
        end
    end 
    else begin
        done <= 0;  // IMPORTANT: prevent latch/glitch
    end
end

endmodule