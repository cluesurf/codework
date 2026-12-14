#include <core.p4>

enum ScoreBand {
    Perfect,
    Strong,
    Passing,
    Retry
}

header score_h {
    bit<8> value;
}

parser ClassifyScore(packet_in pkt, out score_h hdr, out ScoreBand band) {
    state start {
        pkt.extract(hdr);
        transition select(hdr.value) {
            8w100        : perfect;
            8w80 .. 8w99 : strong;
            8w60 .. 8w79 : passing;
            default      : retry;
        }
    }
    state perfect { band = ScoreBand.Perfect; transition accept; }
    state strong  { band = ScoreBand.Strong;  transition accept; }
    state passing { band = ScoreBand.Passing; transition accept; }
    state retry   { band = ScoreBand.Retry;   transition accept; }
}
