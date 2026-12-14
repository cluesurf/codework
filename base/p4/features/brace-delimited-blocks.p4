#include <core.p4>

int<32> clamp(in int<32> value, in int<32> low, in int<32> high) {
    if (value < low) {
        return low;
    }
    if (value > high) {
        return high;
    }
    return value;
}

control ClampDemo(out int<32> highHit, out int<32> lowHit, out int<32> midHit) {
    apply {
        highHit = clamp(32s15, 32s0, 32s10);  // 10
        lowHit  = clamp(-32s3, 32s0, 32s10);  // 0
        midHit  = clamp(32s7,  32s0, 32s10);  // 7
    }
}
