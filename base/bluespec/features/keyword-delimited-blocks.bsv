function String classifySign(Int#(32) n);
    if (n > 0) begin
        return "positive";
    end else if (n < 0) begin
        return "negative";
    end else begin
        return "zero";
    end
endfunction
