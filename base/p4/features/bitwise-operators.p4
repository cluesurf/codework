#include <core.p4>

struct bitwise_out_t {
    bit<4> and_val;
    bit<4> or_val;
    bit<4> xor_val;
    bit<4> not_val;
}

bitwise_out_t evalBitwise() {
    bit<4> maskA = 4w0b1100;
    bit<4> maskB = 4w0b1010;
    return {
        and_val = maskA & maskB, // 4w0b1000 (8)
        or_val  = maskA | maskB, // 4w0b1110 (14)
        xor_val = maskA ^ maskB, // 4w0b0110 (6)
        not_val = ~maskA         // 4w0b0011 (3)
    };
}
