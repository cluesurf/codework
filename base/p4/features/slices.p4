#include <core.p4>

bit<16> sumMiddleSlice() {
    // Pack five 8-bit values [10, 20, 30, 40, 50] into a 40-bit word
    bit<40> items = 8w10 ++ 8w20 ++ 8w30 ++ 8w40 ++ 8w50;
    // Zero-copy bit-slice for middle elements [20, 30, 40]
    bit<24> middle = items[31:8];
    return (bit<16>)middle[23:16] + (bit<16>)middle[15:8] + (bit<16>)middle[7:0]; // 90
}

control SlicesDemo(out bit<16> total) {
    apply {
        total = sumMiddleSlice(); // 90
    }
}
