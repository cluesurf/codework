Bit#(4) maskA = 4'b1100;
Bit#(4) maskB = 4'b1010;
Bit#(4) andVal = maskA & maskB; // 4'b1000 (8)
Bit#(4) orVal  = maskA | maskB; // 4'b1110 (14)
Bit#(4) xorVal = maskA ^ maskB; // 4'b0110 (6)
Bit#(4) notVal = ~maskA;        // 4'b0011 (3)
