#include <core.p4>

bit<32> addTenLocally(in bit<32> amount) {
    // P4 `in` parameters are copy-in (read-only value copies)
    bit<32> localAmount = amount;
    localAmount = localAmount + 32w10;
    return localAmount;
}

control CallByValueDemo(out bit<32> returned, out bit<32> unchangedPrice) {
    apply {
        bit<32> price = 32w50;
        returned       = addTenLocally(price); // 60
        unchangedPrice = price;                // 50
    }
}
