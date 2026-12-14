import ballerina/io;

public function main() {
    int maskA = 0xC; // 1100
    int maskB = 0xA; // 1010
    int andBits = maskA & maskB;
    int orBits = maskA | maskB;
    int xorBits = maskA ^ maskB;
    int notBits = (~maskA) & 0xF;
    io:println(string `${andBits}, ${orBits}, ${xorBits}, ${notBits}`);
}
