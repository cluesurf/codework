import ballerina/io;

function circleArea(float radius) returns float {
    return 3.141592653589793 * radius * radius;
}

public function main() {
    float area = circleArea(2.5);
    float posInf = 1.0 / 0.0;
    float nanVal = 0.0 / 0.0;
    io:println(area);
    io:println(posInf);
    io:println(float:isNaN(nanVal));
}
