import ballerina/io;

function readEscaped() returns string {
    string 'type = "widget";
    string 'class = 'type;
    return 'class;
}

public function main() {
    io:println(readEscaped());
}
