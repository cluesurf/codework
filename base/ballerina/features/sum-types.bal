import ballerina/io;

type Circle record {|
    "circle" kind = "circle";
    float radius;
|};

type Rectangle record {|
    "rectangle" kind = "rectangle";
    float width;
    float height;
|};

type Shape Circle|Rectangle;

function area(Shape shape) returns float {
    if shape is Circle {
        return 3.14159265 * shape.radius * shape.radius;
    }
    return shape.width * shape.height;
}

public function main() {
    io:println(area({radius: 2.0}));
    io:println(area({width: 3.0, height: 4.0}));
}
