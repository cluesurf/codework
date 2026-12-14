#include <core.p4>

header score_h {
    bit<32> value;
}

void clampAndDouble(inout bit<32> value) {
    if (value > 32w10) {
        value = 32w10;
    }
    value = value * 32w2;
}

control CopyInCopyOutDemo(inout score_h score) {
    apply {
        // P4 inout copies score.value in at entry and writes it back once on return
        clampAndDouble(score.value);
    }
}
