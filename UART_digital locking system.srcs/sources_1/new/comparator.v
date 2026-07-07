module comparator(
    input clk,
    input rst,
    input rx_done,
    input [31:0] data_out,
    output reg match
);

parameter [31:0] pass = 32'h01090805;

always @(posedge clk or posedge rst) begin
    if (rst)
        match <= 0;
    else if (rx_done)
        match <= (data_out == pass);
    else
        match <= 0;
end

endmodule