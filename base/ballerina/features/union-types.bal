import ballerina/io;

function formatId(int|string id) returns string {
    if id is int {
        return string `#${id}`;
    }
    return string `@${id}`;
}

public function main() {
    io:println(formatId(42));
    io:println(formatId("ada"));
}
