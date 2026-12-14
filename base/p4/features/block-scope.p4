#include <core.p4>

tuple<bit<32>, bit<32>> blockScopeDemo() {
    bit<32> total = 32w10;
    bit<32> innerTotal = 32w0;
    {
        bit<32> total = 32w25;
        innerTotal = total;
    }
    return { innerTotal, total }; // { 25, 10 }
}

control BlockScopeControl(out bit<32> innerVal, out bit<32> outerVal) {
    apply {
        tuple<bit<32>, bit<32>> pair = blockScopeDemo();
        innerVal = pair[0];
        outerVal = pair[1];
    }
}
