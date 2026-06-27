module voting_system(
    input clk,
    input reset,
    input [2:0] s,      
    input votebtt,        
    input nextbtt,        
    output reg [3:0] an,   
    output reg [6:0] seg   
);

    reg [3:0] count1 = 0;
    reg [3:0] count2 = 0;
    reg [3:0] count3 = 0;
    reg [1:0] current_display = 0; // 0: A, 1: B, 2: C

    reg vote_prev = 0;
    reg next_prev = 0;

    wire debounced_vote = votebtt & ~vote_prev;
    wire debounced_next = nextbtt & ~next_prev;

    always @(posedge clk) begin
        vote_prev <= votebtt;
        next_prev <= nextbtt;
    end

    always @(posedge clk) begin
        if (reset) begin
            count1 <= 0;
            count2 <= 0;
            count3 <= 0;
        end else if (debounced_vote) begin
            if (s[0]) count1 <= count1 + 1;
            else if (s[1]) count2 <= count2 + 1;
            else if (s[2]) count3 <= count3 + 1;
        end else if (debounced_next) begin
            current_display <= current_display + 1;
        end
    end

    always @(*) begin
        case(current_display)
            2'd0: begin 
                an = 4'b1110;
                seg = seg_decoder(count1);
            end
            2'd1: begin 
                an = 4'b1101;
                seg = seg_decoder(count2);
            end
            2'd2: begin 
                an = 4'b1011;
                seg = seg_decoder(count3);
            end
            default: begin
                an = 4'b1111;
                seg = 7'b1111111;
            end
        endcase
    end

    // 7-segment decoder
    function [6:0] seg_decoder;
        input [3:0] num;
        case(num)
            4'd0: seg_decoder = 7'b1000000;
            4'd1: seg_decoder = 7'b1111001;
            4'd2: seg_decoder = 7'b0100100;
            4'd3: seg_decoder = 7'b0110000;
            4'd4: seg_decoder = 7'b0011001;
            4'd5: seg_decoder = 7'b0010010;
            4'd6: seg_decoder = 7'b0000010;
            4'd7: seg_decoder = 7'b1111000;
            4'd8: seg_decoder = 7'b0000000;
            4'd9: seg_decoder = 7'b0010000;
            default: seg_decoder = 7'b1111111;
        endcase
    endfunction

endmodule
