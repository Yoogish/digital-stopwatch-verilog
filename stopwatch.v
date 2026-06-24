module stopwatch(
    input clk,
    input rst,
    input enable,

    output reg [5:0] seconds,
    output reg [5:0] minutes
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

endmodule