`timescale 1ns/1ps

module stopwatch_tb;

reg clk;
reg rst;
reg enable;

wire [5:0] seconds;
wire [5:0] minutes;

stopwatch uut(
    .clk(clk),
    .rst(rst),
    .enable(enable),
    .seconds(seconds),
    .minutes(minutes)
);

always #5 clk = ~clk;

initial begin

    $monitor("Time=%0t Enable=%b Reset=%b Minutes=%d Seconds=%d",
             $time, enable, rst, minutes, seconds);

    clk = 0;
    rst = 1;
    enable = 0;

    #10 rst = 0;

    #10 enable = 1;

    #200 enable = 0;

    #30 enable = 1;

    #100 rst = 1;

    #10 rst = 0;

    #100 $finish;

end

initial begin
    $dumpfile("stopwatch.vcd");
    $dumpvars(0, stopwatch_tb);
end

endmodule