#include <core.p4>

header PacketFlags {
    bit<3> version;
    bit<2> priority;
    bit<1> active;
    bit<2> reserved;
}

control BitFieldsDemo(out PacketFlags flags, out bool ok, out bit<32> byteSize) {
    apply {
        flags.setValid();
        flags.version  = 3w5;
        flags.priority = 2w3;
        flags.active   = 1w1;
        flags.reserved = 2w0;
        byteSize = flags.minSizeInBytes(); // 1 byte
        ok = (flags.version == 3w5) && (flags.priority == 2w3) && (flags.active == 1w1);
    }
}
