#include <core.p4>

void unpackPair(
    in tuple<bit<32>, bit<32>> pair,
    out bit<32> first,
    out bit<32> second
) {
    first  = pair[0];
    second = pair[1];
}

bit<32> secondValue(in tuple<bit<32>, bit<32>> pair) {
    bit<32> kept;
    // Discard the first out parameter using the blank identifier _
    unpackPair(pair, _, kept);
    return kept;
}

control DiscardDemo(out bit<32> result) {
    apply {
        result = secondValue({ 32w10, 32w42 }); // 42
    }
}
