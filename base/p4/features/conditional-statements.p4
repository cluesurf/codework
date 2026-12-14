#include <core.p4>

enum SignTag {
    Pos,
    Zero,
    Neg
}

void record_sign(in int<32> n, out SignTag tag) {
    if (n > 32s0) {
        tag = SignTag.Pos;
    } else if (n == 32s0) {
        tag = SignTag.Zero;
    } else {
        tag = SignTag.Neg;
    }
}

control ConditionalStmtDemo(out SignTag p, out SignTag z, out SignTag neg) {
    apply {
        record_sign(32s4, p);    // Pos
        record_sign(32s0, z);    // Zero
        record_sign(-32s9, neg); // Neg
    }
}
