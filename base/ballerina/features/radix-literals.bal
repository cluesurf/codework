import ballerina/io;

// Ballerina supports decimal and 0x hex integer literals plus base16 byte literals.
function parseBase(string digits, int radix) returns int {
    int total = 0;
    foreach int i in 0 ..< digits.length() {
        int digit = digits.getCodePoint(i) - 48;
        total = total * radix + digit;
    }
    return total;
}

public function main() {
    int fromHex = 0x2A;
    byte[] fromBase16 = base16 `2A`;
    int fromBinary = parseBase("101010", 2);
    int fromOctal = parseBase("52", 8);
    io:println(fromHex == 42 && fromBase16[0] == 42 && fromBinary == 42 && fromOctal == 42);
}
