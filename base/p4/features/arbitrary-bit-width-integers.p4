#include <core.p4>

typedef bit<5>  u5;
typedef int<12> i12;

control ArbitraryBitWidthDemo(out u5 sum5, out i12 sum12, out u5 wrapped) {
    apply {
        u5  a   = 5w12;
        u5  b   = 5w7;
        sum5    = a + b;            // 5w19

        i12 x   = 12s1000;
        i12 y   = 12s1000;
        sum12   = x + y;            // 12s2000

        wrapped = 5w31 + 5w1;       // wraps modulo 32 to 5w0
    }
}
