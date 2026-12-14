#include <core.p4>
#include <v1model.p4>

// Build target directly with: p4c --target bmv2 --arch v1model greet.p4
header greet_h { bit<32> message_id; }
struct headers_t { greet_h greet; }
struct meta_t {}

parser GreetParser(packet_in pkt, out headers_t hdr, inout meta_t m, inout standard_metadata_t sm) {
    state start { pkt.extract(hdr.greet); transition accept; }
}
control VerifyCk(inout headers_t hdr, inout meta_t m) { apply {} }
control GreetIngress(inout headers_t hdr, inout meta_t m, inout standard_metadata_t sm) {
    apply { sm.egress_spec = 9w1; }
}
control GreetEgress(inout headers_t hdr, inout meta_t m, inout standard_metadata_t sm) { apply {} }
control ComputeCk(inout headers_t hdr, inout meta_t m) { apply {} }
control GreetDeparser(packet_out pkt, in headers_t hdr) {
    apply { pkt.emit(hdr.greet); }
}

V1Switch(GreetParser(), VerifyCk(), GreetIngress(), GreetEgress(), ComputeCk(), GreetDeparser()) main;
