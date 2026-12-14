#include <iostream>
#include <stdexcept>

class Rectangle {
public:
    int width;
    int height;
    int area;

    Rectangle(int w, int h) : width(w), height(h), area(w * h) {
        if (w <= 0 || h <= 0) throw std::invalid_argument("dimensions must be positive");
    }
};

int main() {
    Rectangle rect{3, 6};
    std::cout << rect.width << 'x' << rect.height << '=' << rect.area << '\n';
}
