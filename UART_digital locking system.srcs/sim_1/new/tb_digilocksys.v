`timescale 1ps/1ps

module tb_digilocksys;

reg clk;
reg rst;
reg serial_in;
wire unlock;



parameter SIM_CLKS_PER_BIT = 10415;


// DUT
top_uart #(.CLKS_PER_BIT(SIM_CLKS_PER_BIT)) uut (
    .clk(clk),
    .rst(rst),
    .serial_in(serial_in),
    .unlock(unlock)

);



// Clock
initial clk = 0;
always #5000 clk = ~clk;

// UART SEND TASK
task UART_SEND;
input [7:0] data;
integer i;
begin
    serial_in = 0;  // start bit
   repeat(SIM_CLKS_PER_BIT)@(posedge clk);

    for(i=0;i<8;i=i+1)
    begin
        serial_in = data[i];
        repeat(SIM_CLKS_PER_BIT)@(posedge clk);
    end

    serial_in = 1; // stop bit
     repeat(SIM_CLKS_PER_BIT)@(posedge clk);
end
endtask





// Stimulus
initial
begin
    serial_in = 1;
    rst = 1;
    repeat(1) @(posedge clk);
    rst = 0;
  repeat(5) @(posedge clk);
    // send correct password
       UART_SEND(8'h01);
    UART_SEND(8'h09);
    UART_SEND(8'h08);
    UART_SEND(8'h05);


 
   UART_SEND(8'h01);
    UART_SEND(8'h07);
    UART_SEND(8'h08);
    UART_SEND(8'h05);
   UART_SEND(8'h01);
    UART_SEND(8'h09);
    UART_SEND(8'h08);
    UART_SEND(8'h05);


  wait(unlock);
$display("UNLOCK SUCCESS");
#1000;
$finish;
end

endmodule