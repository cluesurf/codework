import ballerina/io;

function circleArea(float radius) returns float {
    float π = 3.14159;
    float δ = radius * radius;
    return π * δ;
}

public function main() {
    io:println(circleArea(2.0));
    io:println(circleArea(1.0));
}
