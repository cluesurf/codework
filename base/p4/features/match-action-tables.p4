#include <core.p4>
#include <v1model.p4>

header ipv4_t {
    bit<64> prefix_fields;
    bit<8>  ttl;
    bit<8>  protocol;
    bit<16> hdrChecksum;
    bit<32> srcAddr;
    bit<32> dstAddr;
}

struct headers_t { ipv4_t ipv4; }

control Ipv4ForwardControl(inout headers_t hdr, inout standard_metadata_t sm) {
    action forward(bit<9> port) { sm.egress_spec = port; }
    action drop() { mark_to_drop(sm); }

    table ipv4Forward {
        key = { hdr.ipv4.dstAddr : lpm; }
        actions = { forward; drop; }
        size = 1024;
        default_action = drop();
    }

    apply {
        if (hdr.ipv4.isValid()) {
            ipv4Forward.apply();
        }
    }
}
