#include <core.p4>

struct Header {
    bit<8>  tag;
    bit<32> id;
}

// P4 headers pack fields bit-contiguously with zero alignment padding (5 bytes)
header PackedHeader {
    bit<8>  tag;
    bit<32> id;
}

control PackedRecordsDemo(out PackedHeader packed, out bit<32> packedBytes) {
    apply {
        packed.setValid();
        packed.tag = 8w1;
        packed.id  = 32w0x01020304;
        packedBytes = packed.minSizeInBytes(); // 5 bytes
    }
}
