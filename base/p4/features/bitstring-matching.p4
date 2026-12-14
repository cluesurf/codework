#include <core.p4>

header packet_bits_h {
    bit<4> version;
    bit<4> flags;
    bit<8> len;
    bit<8> payload;
}

parser DecodePacket(packet_in pkt, out packet_bits_h hdr, out bool accepted) {
    state start {
        pkt.extract(hdr);
        // Bytes [0x63, 0x01, 0xFF] unpack directly to (6, 3, 1, 255)
        transition select(hdr.version, hdr.flags) {
            (4w6, 4w3) : ok;
            (4w4, _)   : ok;
            default    : reject;
        }
    }
    state ok {
        accepted = true;
        transition accept;
    }
}
