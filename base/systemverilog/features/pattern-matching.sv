module pattern_matching;
    function automatic string classify_score(int score);
        case (score) inside
            100:     return "perfect";
            [80:99]: return "strong";
            [60:79]: return "passing";
            default: return "retry";
        endcase
    endfunction

    initial begin
        $display("%s %s %s %s",
                 classify_score(100),
                 classify_score(88),
                 classify_score(65),
                 classify_score(42));
    end
endmodule
