function Int#(32) squareSum(Int#(32) a, Int#(32) b);
    // Pure value function: console I/O or register updates require an Action return type
    return a * a + b * b;
endfunction

Int#(32) result = squareSum(3, 4); // 25
