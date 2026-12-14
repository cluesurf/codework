#include <core.p4>

header EthernetHeader {
    bit<48> dstAddr;
    bit<48> srcAddr;
    bit<16> etherType;
}

header Ipv4Header {
    bit<64> prefix_fields;
    bit<32> checksum_and_proto;
    bit<32> srcAddr;
    bit<32> dstAddr;
}

struct headers_t {
    EthernetHeader ethernet;
    Ipv4Header     ipv4;
}

parser PacketParser(packet_in pkt, out headers_t hdr) {
    state start {
        pkt.extract(hdr.ethernet);
        transition select(hdr.ethernet.etherType) {
            16w0x0800 : parseIpv4;
            default   : accept;
        }
    }
    state parseIpv4 {
        pkt.extract(hdr.ipv4);
        transition accept;
    }
}
