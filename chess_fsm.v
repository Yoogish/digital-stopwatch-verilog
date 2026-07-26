module chess_fsm (
    input clk,
    input rst,
    input p1_btn,
    input p2_btn,
    input pause_btn,
    input p1_timeout,
    input p2_timeout,
    
    output reg p1_timer_en,
    output reg p2_timer_en,
    output reg p1_add_inc,
    output reg p2_add_inc,
    output reg [2:0] state
);

    localparam IDLE    = 3'b000, P1_TURN = 3'b001, P2_TURN = 3'b010;
    localparam PAUSED  = 3'b011, P1_WIN  = 3'b100, P2_WIN  = 3'b101;

    reg [2:0] next_state, return_state;

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            state <= IDLE;
            return_state <= IDLE;
        end else begin
            state <= next_state;
            if (state == P1_TURN || state == P2_TURN) return_state <= state;
        end
    end

    always @(*) begin
        next_state = state;
        p1_timer_en = 0; p2_timer_en = 0;
        p1_add_inc = 0; p2_add_inc = 0;

        case (state)
            IDLE: if (p1_btn || p2_btn) next_state = P1_TURN;
            P1_TURN: begin
                p1_timer_en = 1;
                if (p1_timeout) next_state = P2_WIN;
                else if (pause_btn) next_state = PAUSED;
                else if (p1_btn) begin p1_add_inc = 1; next_state = P2_TURN; end
            end
            P2_TURN: begin
                p2_timer_en = 1;
                if (p2_timeout) next_state = P1_WIN;
                else if (pause_btn) next_state = PAUSED;
                else if (p2_btn) begin p2_add_inc = 1; next_state = P1_TURN; end
            end
            PAUSED: if (pause_btn) next_state = return_state;
            default: next_state = state;
        endcase
    end
endmodule