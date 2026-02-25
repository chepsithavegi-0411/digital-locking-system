module output_control(
    input clk,
    input reset,
    input match,          
    output reg unlock    
);
    
    parameter TIMEOUT = 50_000_000; 
    reg [31:0] cnt;
    reg match_d;

    always @(posedge clk or posedge reset) begin
        if (reset) begin
            unlock <= 0;
            cnt    <= 0;
            match_d <= 0;
        end else begin
            match_d <= match;  
            if (match && !match_d) begin
                unlock <= 1;
                cnt    <= 0;
            end else if (unlock) begin
                if (cnt < TIMEOUT) begin
                    cnt <= cnt + 1;
                end else begin
                    unlock <= 0;
                    cnt    <= 0;
                end
            end
        end
    end
endmodule