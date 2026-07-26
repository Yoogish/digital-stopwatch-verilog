module chess_clock_top (
    input clk,
    input rst,
    input raw_p1_btn,
    input raw_p2_btn,
    input raw_pause_btn,
    
    // Output hooks for multiplexed display or LEDs
    output [5:0] p1_mins, p1_secs,
    output [5:0] p2_mins, p2_secs,
    output [2:0] current_state
);

    wire p1_btn_clean, p2_btn_clean, pause_btn_clean;
    wire p1_en, p2_en, p1_inc, p2_inc;
    wire p1_out, p2_out;

    // Input Conditioning
    debouncer d1 (.clk(clk), .rst(rst), .btn_in(raw_p1_btn), .btn_pulse(p1_btn_clean));
    debouncer d2 (.clk(clk), .rst(rst), .btn_in(raw_p2_btn), .btn_pulse(p2_btn_clean));
    debouncer d3 (.clk(clk), .rst(rst), .btn_in(raw_pause_btn), .btn_pulse(pause_btn_clean));

    // Dual Timers
    fischer_timer timer_1 (.clk(clk), .rst(rst), .en(p1_en), .add_inc(p1_inc), 
                           .minutes(p1_mins), .seconds(p1_secs), .timeout(p1_out));
    fischer_timer timer_2 (.clk(clk), .rst(rst), .en(p2_en), .add_inc(p2_inc), 
                           .minutes(p2_mins), .seconds(p2_secs), .timeout(p2_out));

    // Master FSM
    chess_fsm ctrl (.clk(clk), .rst(rst), .p1_btn(p1_btn_clean), .p2_btn(p2_btn_clean), 
                    .pause_btn(pause_btn_clean), .p1_timeout(p1_out), .p2_timeout(p2_out),
                    .p1_timer_en(p1_en), .p2_timer_en(p2_en), .p1_add_inc(p1_inc), 
                    .p2_add_inc(p2_inc), .state(current_state));

endmodule