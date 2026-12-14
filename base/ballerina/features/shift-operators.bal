import ballerina/io;

public function main() {
    int leftShift = 3 << 2;
    int arithmeticRight = -16 >> 2;
    int logicalRight32 = (-16 & 0xFFFFFFFF) >>> 2;
    io:println(leftShift);
    io:println(arithmeticRight);
    io:println(logicalRight32);
}
