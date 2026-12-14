import ballerina/io;

public function main() {
    [string, int] pioneer = ["Ada", 1843];
    string first = pioneer[0];
    int second = pioneer[1];
    io:println(string `${first}, ${second}`);
}
