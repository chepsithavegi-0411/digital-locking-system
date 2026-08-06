module pswd_fsm(
    input clk,
    input reset,
    input rx_done,      
    input buf_done,             
    output reg clr      );

  wire match;
    parameter IDLE    = 2'b00,
              COLLECT = 2'b01,
              CHECK   = 2'b10,
              CLEAR   = 2'b11;

    reg [1:0] state, next_state;


    always @(posedge clk or posedge reset) begin
        if (reset)
            state <= IDLE;
        else
            state <= next_state;
    end

  
    always @(*) begin
        case (state)
            IDLE: begin
                if (rx_done)
                    next_state = COLLECT;
                else
                    next_state = IDLE;
            end

            COLLECT: begin
                if (buf_done)
                    next_state = CHECK;
                else
                    next_state = COLLECT;
            end
            
            CHECK:
begin
    if(match)
        next_state = CLEAR;
    else
        next_state = CLEAR;
end

            CLEAR: begin
                next_state = IDLE;
            end

            default: next_state = IDLE;
        endcase
    end

    
    always @(posedge clk or posedge reset) begin
        if (reset)
            clr <= 0;
        else begin
            case (state)
                CLEAR: clr <= 1;  
                default: clr <= 0;
            endcase
        end
    end

endmodule