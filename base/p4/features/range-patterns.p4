#include <core.p4>

enum Grade {
    A,
    B,
    C
}

header score_h {
    bit<8> score;
}

parser GradeParser(packet_in pkt, out score_h hdr, out Grade grade) {
    state start {
        pkt.extract(hdr);
        transition select(hdr.score) {
            8w90 .. 8w100 : grade_a;
            8w80 .. 8w89  : grade_b;
            8w0  .. 8w79  : grade_c;
            default       : grade_c;
        }
    }
    state grade_a { grade = Grade.A; transition accept; }
    state grade_b { grade = Grade.B; transition accept; }
    state grade_c { grade = Grade.C; transition accept; }
}
