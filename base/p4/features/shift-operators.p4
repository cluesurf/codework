#include <core.p4>

control ShiftOperatorsDemo(out int<32> leftVal, out int<32> arithRight, out bit<32> logicRight) {
    apply {
        int<32> negSixteen = -32s16;
        leftVal    = 32s3 << 2;                  // 12
        arithRight = negSixteen >> 2;            // -4 (sign-extending)
        logicRight = ((bit<32>)negSixteen) >> 2; // 1073741820 (zero-filling)
    }
}
