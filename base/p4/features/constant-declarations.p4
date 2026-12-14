#include <core.p4>

const bit<32> MAX_RETRIES = 32w3;

bit<32> totalAttempts(in bit<32> extra) {
    return MAX_RETRIES + extra;
}

control ConstantsDemo(out bit<32> attempts) {
    apply {
        attempts = totalAttempts(32w2); // 5
    }
}
