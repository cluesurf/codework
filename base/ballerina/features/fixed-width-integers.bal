import ballerina/io;

public function main() {
    int:Signed8 small = 127;
    int:Unsigned16 port = 65535;
    int counter = 1000000000000;
    io:println(string `Signed8 (1 byte): ${small}`);
    io:println(string `Unsigned16 (2 bytes): ${port}`);
    io:println(string `Int64 (8 bytes): ${counter}`);
}
