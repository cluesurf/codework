import ballerina/io;

type Point2D [float, float];

function manhattan(Point2D p) returns float {
    return float:abs(p[0]) + float:abs(p[1]);
}

public function main() {
    [float, float] raw = [3.0, 4.0];
    io:println(manhattan(raw));
}
