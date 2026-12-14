#include <core.p4>

control WrappingArithmeticDemo(out bit<8> wrappedAdd, out bit<8> wrappedSub) {
    apply {
        // Standard + and - on bit<8> wrap modulo 256 without trapping
        wrappedAdd = 8w250 + 8w10; // 8w4
        wrappedSub = 8w2   - 8w5;  // 8w253
    }
}
