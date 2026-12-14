#include <core.p4>

const bit<32> base = 32w10;

bit<32> addBase(in bit<32> x) {
    return x + base;
}

bit<32> callerDemo() {
    bit<32> base = 32w100;
    // Resolves outer base (10) rather than caller local base (100)
    bit<32> sum = addBase(32w5);
    return (base > 32w0) ? sum : 32w0; // 15
}
