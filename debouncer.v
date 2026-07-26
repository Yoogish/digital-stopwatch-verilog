module debouncer #(parameter WAIT_CYCLES = 50000) (
    input clk,
    input rst,
    input btn_in,
    output reg btn_pulse
);
    // 2-Stage Synchronizer
    reg sync_0, sync_1;
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            sync_0 <= 0;
            sync_1 <= 0;
        end else begin
            sync_0 <= btn_in;
            sync_1 <= sync_0;
        end
    end

    // Debounce Counter and Edge Detection
    reg [15:0] count;
    reg btn_state;
    
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            count <= 0;
            btn_state <= 0;
            btn_pulse <= 0;
        end else begin
            btn_pulse <= 0; // Default to 0, only pulse for 1 cycle
            if (sync_1 != btn_state) begin
                if (count < WAIT_CYCLES) begin
                    count <= count + 1;
                end else begin
                    btn_state <= sync_1;
                    count <= 0;
                    if (sync_1 == 1'b1) btn_pulse <= 1'b1; // Rising edge pulse
                end
            end else begin
                count <= 0;
            end
        end
    end
endmodule