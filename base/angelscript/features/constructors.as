class Rectangle {
    int width;
    int height;
    int area;

    Rectangle(int width, int height) {
        if (width <= 0 || height <= 0) {
            throw("dimensions must be positive");
        }
        this.width = width;
        this.height = height;
        this.area = width * height;
    }
}

void main() {
    Rectangle rect(3, 6);
    print(rect.area + "\n");
    try { Rectangle bad(-1, 4); } catch { print("rejected\n"); }
}
