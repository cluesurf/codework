#include <iostream>
#include <numbers>
#include <variant>

struct Circle { double radius; };
struct Rectangle { double width; double height; };
using Shape = std::variant<Circle, Rectangle>;

double area(const Shape& shape) {
    return std::visit([](const auto& value) -> double {
        using T = std::decay_t<decltype(value)>;
        if constexpr (std::is_same_v<T, Circle>) {
            return std::numbers::pi * value.radius * value.radius;
        } else {
            return value.width * value.height;
        }
    }, shape);
}

int main() {
    std::cout << area(Circle{2.0}) << '\n';
    std::cout << area(Rectangle{3.0, 4.0}) << '\n';
}
