function Int#(32) lineTotal(Int#(32) unitPrice, Int#(32) quantity);
    return unitPrice * quantity;
endfunction

Int#(32) total = lineTotal(15, 3); // 45; mismatched types fail compilation
