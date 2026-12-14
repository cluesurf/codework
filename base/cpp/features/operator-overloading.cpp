#include <iostream>

struct Vec2 {
    int x;
    int y;

    Vec2 operator+(const Vec2& other) const {
        return {x + other.x, y + other.y};
    }
};

int main() {
    Vec2 sum = Vec2{1, 2} + Vec2{3, 4};
    std::cout << '(' << sum.x << ", " << sum.y << ")\n";
}
