#include <iomanip>
#include <iostream>
#include <numbers>
#include <variant>

template <typename... Handlers>
struct Overloaded : Handlers... { using Handlers::operator()...; };
template <typename... Handlers>
Overloaded(Handlers...) -> Overloaded<Handlers...>;

struct Circle { double radius; };
struct Rect { double width; double height; };
using Shape = std::variant<Circle, Rect>;

double area(const Shape& shape) {
    return std::visit(Overloaded{
        [](const Circle& circle) { return std::numbers::pi * circle.radius * circle.radius; },
        [](const Rect& rectangle) { return rectangle.width * rectangle.height; },
    }, shape);
}

int main() {
    std::cout << std::fixed << std::setprecision(5) << area(Circle{2.0}) << ' '
              << std::setprecision(1) << area(Rect{3.0, 4.0}) << '\n';
}
