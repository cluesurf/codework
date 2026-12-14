#include <core.p4>

header triple_h {
    bit<8> first;
    bit<8> second;
    bit<8> third;
}

parser MiddleWildcard(packet_in pkt, out triple_h triple, out bit<8> middle) {
    state start {
        pkt.extract(triple);
        transition select(triple.first, triple.second, triple.third) {
            (_, 8w42, _) : hit;
            default      : done;
        }
    }
    state hit  { middle = triple.second; transition accept; }
    state done { middle = triple.second; transition accept; }
}
