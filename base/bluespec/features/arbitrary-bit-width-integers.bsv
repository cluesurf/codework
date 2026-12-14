UInt#(5) a = 12;
UInt#(5) b = 7;
UInt#(5) sum = a + b;        // 19
UInt#(5) max5 = 31;
UInt#(5) wrapped = max5 + 1; // wraps modulo 32 to 0
Int#(12) signedMin = -2048;  // 12-bit signed range: -2048 .. 2047
