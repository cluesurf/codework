#include <core.p4>

bool tryParsePort(in bit<32> ascii4, out bit<16> port) {
    bit<8> d0 = ascii4[31:24];
    bit<8> d1 = ascii4[23:16];
    bit<8> d2 = ascii4[15:8];
    bit<8> d3 = ascii4[7:0];
    if (d0 >= 8w48 && d0 <= 8w57 && d1 >= 8w48 && d1 <= 8w57 &&
        d2 >= 8w48 && d2 <= 8w57 && d3 >= 8w48 && d3 <= 8w57) {
        port = (bit<16>)(d0 - 8w48) * 16w1000
             + (bit<16>)(d1 - 8w48) * 16w100
             + (bit<16>)(d2 - 8w48) * 16w10
             + (bit<16>)(d3 - 8w48);
        return true;
    }
    port = 16w0;
    return false;
}

control OutputParamsDemo(out bool okGood, out bit<16> portGood, out bool okBad, out bit<16> portBad) {
    apply {
        okGood = tryParsePort(32w0x38303830, portGood); // "8080" -> true, 8080
        okBad  = tryParsePort(32w0x61626300, portBad);  // "abc" -> false, 0
    }
}
