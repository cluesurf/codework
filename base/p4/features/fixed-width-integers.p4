#include <core.p4>

header fixed_ints_h {
    int<8>  small;   // 1 byte
    bit<16> port;    // 2 bytes
    int<64> counter; // 8 bytes
}

control FixedWidthDemo(out fixed_ints_h vals, out bit<32> byteSize) {
    apply {
        vals.setValid();
        vals.small   = 8s127;
        vals.port    = 16w65535;
        vals.counter = 64s1_000_000_000_000;
        byteSize     = vals.minSizeInBytes(); // 11 bytes (1 + 2 + 8)
    }
}
