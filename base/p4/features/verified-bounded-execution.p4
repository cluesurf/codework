#include <core.p4>

header label_h {
    bit<20> label;
    bit<3>  tc;
    bit<1>  bottom_of_stack;
    bit<8>  ttl;
}

// Bounded to at most 8 header extractions; a 9th traps with error.StackOutOfBounds.
// P4_16 omits unbounded while loops to guarantee bounded execution per packet.
parser BoundedPacketScan(packet_in pkt, out label_h[8] stack) {
    state start {
        transition parse_label;
    }
    state parse_label {
        pkt.extract(stack.next);
        transition select(stack.last.bottom_of_stack) {
            1w1 : accept;
            1w0 : parse_label;
        }
    }
}
