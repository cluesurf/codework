#include <core.p4>

header ieee_fields_h {
    bit<1>  sign;
    bit<8>  exponent;
    bit<23> mantissa;
}

header raw_word_h {
    bit<32> bits;
}

// Header union shares a single 4-byte storage slot across alternatives
header_union FloatBits {
    ieee_fields_h fields;
    raw_word_h    raw;
}

control UntaggedUnionDemo(inout FloatBits fb, out bit<32> pattern) {
    apply {
        fb.raw.setValid();
        fb.raw.bits = 32w0x3F800000; // IEEE-754 1.0f bit pattern
        pattern = fb.raw.bits;
    }
}
