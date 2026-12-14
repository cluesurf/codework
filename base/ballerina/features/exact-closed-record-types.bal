import ballerina/io;

type Point2D record {|
    int x;
    int y;
|};

function sumPoint(Point2D p) returns int {
    return p.x + p.y;
}

public function main() {
    Point2D originOffset = {x: 3, y: 4};
    // Point2D invalid = {x: 3, y: 4, z: 5}; // Compile error: undefined field 'z'
    io:println(sumPoint(originOffset));
}
