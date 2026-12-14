import ballerina/io;

type Direction "north"|"south"|"east"|"west";

function step(Direction direction) returns [int, int] {
    match direction {
        "north" => { return [0, 1]; }
        "south" => { return [0, -1]; }
        "east" => { return [1, 0]; }
        "west" => { return [-1, 0]; }
    }
}

public function main() {
    io:println(step("north"));
    // step("nort"); // Compile error: incompatible types for Direction
}
