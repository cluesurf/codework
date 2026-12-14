#include <core.p4>

const bit<32> ONE_MILLION   = 32w1_000_000;
const bit<32> PLAIN_MILLION = 32w1000000;

bool matchesOneMillion() {
    return ONE_MILLION == PLAIN_MILLION;
}

control DigitSeparatorsDemo(out bool equal) {
    apply {
        equal = matchesOneMillion(); // true
    }
}
