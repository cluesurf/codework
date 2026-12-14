#include <cstdio>
#include <stdexcept>

class Rectangle {
public:
    Rectangle(int width, int height) : width_(width), height_(height), area_(width * height) {
        if (width <= 0 || height <= 0) {
            throw std::invalid_argument("dimensions must be positive");
        }
    }

    int width() const { return width_; }
    int height() const { return height_; }
    int area() const { return area_; }

private:
    int width_;
    int height_;
    int area_;
};

int main() {
    Rectangle rect{3, 6};
    std::printf("w=%d h=%d area=%d\n", rect.width(), rect.height(), rect.area());
}
