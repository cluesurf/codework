#include <core.p4>

#define MAX_VALUE(a, b) (((a) > (b)) ? (a) : (b))

control TextMacrosDemo(out bit<32> firstMax, out bit<32> secondMax) {
    apply {
        firstMax  = MAX_VALUE(32w10, 32w25);       // 25
        secondMax = MAX_VALUE(32w3 + 32w4, 32w6);  // 7
    }
}
