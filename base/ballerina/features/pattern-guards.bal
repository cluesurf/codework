import ballerina/io;

function comparePair(int x, int y) returns string {
    match [x, y] {
        var [a, b] if a == b => { return "equal"; }
        var [a, b] if a > b => { return "greater"; }
        _ => { return "less"; }
    }
}

public function main() {
    io:println(comparePair(3, 3));
    io:println(comparePair(5, 2));
    io:println(comparePair(1, 4));
}
