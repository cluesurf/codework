#include <core.p4>

header slot_h {
    bit<32> count;
}

bit<32> getIndex(inout bit<32> callCounter) {
    callCounter += 32w1;
    return 32w1;
}

void bumpSlot(inout slot_h[2] counts, inout bit<32> callCounter) {
    // Evaluates getIndex(callCounter) once while adding 5 in place
    counts[getIndex(callCounter)].count += 32w5;
}

control CompoundAssignDemo(inout slot_h[2] counts, out bit<32> calls) {
    apply {
        calls = 32w0;
        bumpSlot(counts, calls); // counts[1].count += 5, calls == 1
    }
}
