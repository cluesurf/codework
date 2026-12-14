#include <core.p4>

header ethernet_t {
    bit<48> dstAddr;
    bit<48> srcAddr;
    bit<16> etherType;
}

header vlan_t {
    bit<3>  pcp;
    bit<1>  dei;
    bit<12> vid;
    bit<16> etherType;
}

struct headers_t {
    ethernet_t ethernet;
    vlan_t     vlanTag;
}

parser VlanParser(packet_in pkt, out headers_t hdr) {
    state start {
        pkt.extract(hdr.ethernet);
        transition select(hdr.ethernet.etherType) {
            16w0x8100 : parse_vlan;
            default   : accept;
        }
    }
    state parse_vlan {
        pkt.extract(hdr.vlanTag);
        transition accept;
    }
}

control VlanControl(inout headers_t hdr, out bool hasVlan) {
    apply {
        hasVlan = hdr.vlanTag.isValid();
    }
}
