import ballerina/io;

type Point record {|
    int x;
    int y;
|};

public function main() {
    Point point = {x: 3, y: 4};
    var {x, y} = point;
    [string, int] entry = ["Ada", 42];
    var [name, score] = entry;
    io:println(string `${x}, ${y}, ${name}, ${score}`);
}
