`timescale 1ns/1ps

module stopwatch_tb;

reg clk;
reg rst;
reg enable;

wire [5:0] seconds;
wire [5:0] minutes;

wire [6:0] sec_ones_seg;
wire [6:0] sec_tens_seg;

stopwatch uut(
    .clk(clk),
    .rst(rst),
    .enable(enable),

    .seconds(seconds),
    .minutes(minutes),

    .sec_ones_seg(sec_ones_seg),
    .sec_tens_seg(sec_tens_seg)
);

always #5 clk = ~clk;

initial begin

    $monitor(
        "Time=%0t Min=%d Sec=%d TensSeg=%b OnesSeg=%b",
        $time,
        minutes,
        seconds,
        sec_tens_seg,
        sec_ones_seg
    );

    clk = 0;
    rst = 1;
    enable = 0;

    #10 rst = 0;

    #10 enable = 1;

    #300 enable = 0;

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