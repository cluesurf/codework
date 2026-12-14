#include <core.p4>

bool safeDividesPow2(in bit<32> divisor, in bit<32> dividend) {
    // Skips right operand when divisor == 0, preventing underflow on (divisor - 1)
    return (divisor != 32w0) && ((dividend & (divisor - 32w1)) == 32w0);
}

bool probeSideEffect(inout bit<32> probeCount) {
    probeCount = probeCount + 32w1;
    return true;
}

control ShortCircuitDemo(out bool zeroDiv, out bool shortOr, out bit<32> probeCount) {
    apply {
        probeCount = 32w0;
        zeroDiv = safeDividesPow2(32w0, 32w10);         // false
        shortOr = true || probeSideEffect(probeCount);  // true, probeCount stays 0
    }
}
