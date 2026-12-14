import ballerina/io;

function checkedAdd(int:Unsigned8 left, int:Unsigned8 right) returns int:Unsigned8|error {
    return trap (<int:Unsigned8>(<int>left + <int>right));
}

public function main() {
    io:println(checkedAdd(200, 50));
    io:println(checkedAdd(250, 10));
}
