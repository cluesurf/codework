0x0c => int maskA; // 0b1100 (12)
0x0a => int maskB; // 0b1010 (10)

<<< (maskA & maskB) >>>;        // 8  (0b1000)
<<< (maskA | maskB) >>>;        // 14 (0b1110)
<<< (maskA ^ maskB) >>>;        // 6  (0b0110)
<<< ((~maskA) & 0x0f) >>>;      // 3  (0b0011)
