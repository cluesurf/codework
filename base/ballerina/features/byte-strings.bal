import ballerina/io;

public function main() {
    readonly & byte[] magic = base16 `50 4E 47 0A`;
    io:println(magic.length());
    io:println(magic);
}
