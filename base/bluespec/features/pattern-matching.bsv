function String classifyScore(Int#(32) score);
    case (score) matches
        100: return "perfect";
        .s &&& (s >= 80 && s <= 99): return "strong";
        .s &&& (s >= 60 && s <= 79): return "passing";
        .*: return "retry";
    endcase
endfunction
