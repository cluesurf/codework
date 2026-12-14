#include <core.p4>

// P4_16 encodes width and signedness directly on literals via <width>w / <width>s prefixes.
header typed_literals_h {
    bit<8>  small;  // 1 byte unsigned
    int<64> wide;   // 8 bytes signed
    bit<32> ratio;  // 4 bytes Q16.16 fixed-point (0.5)
}

control NumericPrefixesDemo(out typed_literals_h nums, out bit<32> totalBytes) {
    apply {
        nums.setValid();
        nums.small = 8w255;
        nums.wide  = 64s1000;
        nums.ratio = 32w0x0000_8000;
        totalBytes = nums.minSizeInBytes(); // 1 + 8 + 4 = 13 bytes
    }
}
