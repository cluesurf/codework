class Rectangle {
    int width;
    int height;
    int area;

    protected void create(int width_value, int height_value) {
        if (width_value <= 0 || height_value <= 0) {
            error("Dimensions must be positive\n");
        }
        width = width_value;
        height = height_value;
        area = width * height;
    }
}

int main() {
    Rectangle box = Rectangle(3, 6);
    mixed failure = catch { Rectangle(-1, 4); };
    write("width=%d height=%d area=%d rejected=%d\n",
          box->width, box->height, box->area, failure != 0);
    return 0;
}
