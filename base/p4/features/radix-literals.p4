#include <core.p4>

const bit<8> FROM_BINARY = 8w0b101010;
const bit<8> FROM_OCTAL  = 8w0o52;
const bit<8> FROM_HEX    = 8w0x2A;

bool allEqualFortyTwo() {
    return (FROM_BINARY == 8w42)
        && (FROM_OCTAL == 8w42)
        && (FROM_HEX == 8w42);
}

control RadixLiteralsDemo(out bool ok) {
    apply {
        ok = allEqualFortyTwo(); // true
    }
}
