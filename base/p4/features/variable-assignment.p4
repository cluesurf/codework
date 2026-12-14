#include <core.p4>

bit<32> updateScore() {
    bit<32> score = 32w10;
    score = score + 32w15; // 25
    score = 32w40;         // 40
    return score;
}

control AssignmentDemo(out bit<32> finalScore) {
    apply {
        finalScore = updateScore(); // 40
    }
}
