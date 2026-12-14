import std.stdio : writeln;

class Rectangle {
    int width;
    int height;
    int area;

    this(int width, int height) {
        if (width <= 0 || height <= 0) {
            throw new Exception("dimensions must be positive");
        }
        this.width = width;
        this.height = height;
        this.area = width * height;
    }
}

void main() {
    auto rectangle = new Rectangle(3, 6);
    writeln(rectangle.width, " ", rectangle.height, " ", rectangle.area);
}
