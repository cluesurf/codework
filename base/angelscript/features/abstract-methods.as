abstract class Shape {
    float area() const {
        return 0.0f;
    }

    string summary() const {
        return "area=" + area();
    }
}

class Rectangle : Shape {
    float width;
    float height;
    Rectangle(float w, float h) { width = w; height = h; }
    float area() const override { return width * height; }
}

void main() {
    // Shape s; // compile-time error: cannot instantiate abstract class
    Shape@ rect = Rectangle(4.0f, 5.0f);
    print(rect.summary() + "\n");
}
