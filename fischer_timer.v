module fischer_timer #(parameter INC_SECS = 3) (
    input clk,
    input rst,
    input en,
    input add_inc,
    output reg [5:0] minutes,
    output reg [5:0] seconds,
    output wire timeout
);
    assign timeout = (minutes == 0 && seconds == 0);

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            minutes <= 6'd10; // Default 10-minute game
            seconds <= 6'd0;
        end else if (add_inc && !timeout) begin
            // Fischer Increment Logic
            if (seconds + INC_SECS > 59) begin
                seconds <= (seconds + INC_SECS) - 60;
                minutes <= minutes + 1;
            end else begin
                seconds <= seconds + INC_SECS;
            end
        end else if (en && !timeout) begin
            // Countdown Logic
            if (seconds == 0) begin
                if (minutes > 0) begin
                    minutes <= minutes - 1;
                    seconds <= 6'd59;
                end
            end else begin
                seconds <= seconds - 1;
            end
        end
    end
endmodule