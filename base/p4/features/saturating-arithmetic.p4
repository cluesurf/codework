#include <core.p4>

control SaturatingArithmeticDemo(out bit<8> clampedHigh, out bit<8> clampedLow) {
    apply {
        clampedHigh = 8w250 |+| 8w20; // 8w255 (clamped at upper bound)
        clampedLow  = 8w5   |-| 8w12; // 8w0   (clamped at lower bound)
    }
}
