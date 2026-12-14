Int#(32) leftVal = 3 << 2;                     // 12
Int#(32) neg = -16;
Int#(32) arithRight = neg >> 2;                // -4 (sign-extended)
UInt#(32) logicRight = unpack(pack(neg)) >> 2; // 1073741820 (zero-filled)
