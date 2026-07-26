`timescale 1ns/1ps

module chess_tb;
    reg clk, rst;
    reg p1_btn, p2_btn, pause_btn;
    
    wire [5:0] p1_mins, p1_secs, p2_mins, p2_secs;
    wire [2:0] state;

    // Instantiate Top Module
    chess_clock_top uut (
        .clk(clk), .rst(rst), 
        .raw_p1_btn(p1_btn), .raw_p2_btn(p2_btn), .raw_pause_btn(pause_btn), 
        .p1_mins(p1_mins), .p1_secs(p1_secs), .p2_mins(p2_mins), .p2_secs(p2_secs), 
        .current_state(state)
    );

    // Speed up simulation by lowering debounce wait time
    defparam uut.d1.WAIT_CYCLES = 2;
    defparam uut.d2.WAIT_CYCLES = 2;
    defparam uut.d3.WAIT_CYCLES = 2;

    always #5 clk = ~clk;

    initial begin
        // 1. Initialize System
        clk = 0; rst = 1; p1_btn = 0; p2_btn = 0; pause_btn = 0;
        #20 rst = 0; #20;

        $display("--- Starting Basic Simulation ---");

        // 2. Test Reset State
        if (state == 3'b000) $display("PASS: System in IDLE");
        else $display("FAIL: System not in IDLE");

        // 3. Test Player 1 Start
        p1_btn = 1; #30; p1_btn = 0; // Simulate physical button press
        #50;                         // Wait for FSM to react
        
        if (state == 3'b001) $display("PASS: FSM moved to P1_TURN");
        else $display("FAIL: FSM did not move to P1_TURN");

        #100; // Let the clock run for a bit

        // 4. Test Pause Function
        pause_btn = 1; #30; pause_btn = 0;
        #50;
        
        if (state == 3'b011) $display("PASS: Game Paused");
        else $display("FAIL: Game did not Pause");

        #100;

        // 5. Test Resume Function
        pause_btn = 1; #30; pause_btn = 0;
        #50;
        
        if (state == 3'b001) $display("PASS: Game Resumed to P1_TURN");
        else $display("FAIL: Game did not Resume");

        // 6. Test Turn Switch (P1 ends turn, goes to P2)
        p1_btn = 1; #30; p1_btn = 0;
        #50;
        
        if (state == 3'b010) $display("PASS: FSM moved to P2_TURN");
        else $display("FAIL: FSM did not move to P2_TURN");

        $display("--- Simulation Complete ---");
        $finish;
    end
endmodule