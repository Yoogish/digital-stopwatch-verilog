module stopwatch(
    input clk,
    input rst,
    input enable,

    output reg [5:0] seconds,
    output reg [5:0] minutes,

    output [6:0] sec_ones_seg,
    output [6:0] sec_tens_seg
);

always @(posedge clk or posedge rst)
begin
    if(rst) begin
        seconds <= 0;
        minutes <= 0;
    end
    else if(enable) begin

        if(seconds == 59) begin
            seconds <= 0;

            if(minutes == 59)
                minutes <= 0;
            else
                minutes <= minutes + 1;

        end
        else begin
            seconds <= seconds + 1;
        end

    end
end

wire [3:0] sec_ones;
wire [3:0] sec_tens;

assign sec_ones = seconds % 10;
assign sec_tens = seconds / 10;

seven_seg disp0(
    .digit(sec_ones),
    .seg(sec_ones_seg)
);

seven_seg disp1(
    .digit(sec_tens),
    .seg(sec_tens_seg)
);

endmodule