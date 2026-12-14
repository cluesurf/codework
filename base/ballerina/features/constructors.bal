import ballerina/io;

class Rectangle {
    public final int width;
    public final int height;
    public final int area;

    function init(int width, int height) returns error? {
        if width <= 0 || height <= 0 {
            return error("width and height must be positive");
        }
        self.width = width;
        self.height = height;
        self.area = width * height;
    }
}

public function main() {
    Rectangle|error valid = new (3, 6);
    Rectangle|error invalid = new (-1, 4);
    if valid is Rectangle {
        io:println(string `${valid.width}, ${valid.height}, ${valid.area}`);
    }
    io:println(invalid is error);
}
