function Int#(32) sumSquares();
    Int#(32) total = 0;
    for (Int#(32) i = 1; i <= 5; i = i + 1) begin
        total = total + i * i;
    end
    return total; // 55
endfunction
