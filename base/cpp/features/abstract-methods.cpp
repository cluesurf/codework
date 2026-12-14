#include <format>
#include <iostream>
#include <string>

class Shape {
public:
    virtual ~Shape() = default;
    virtual double area() const = 0;
    std::string summary() const { return std::format("area={:.1f}", area()); }
};

class Rectangle final : public Shape {
    double width;
    double height;

public:
    Rectangle(double w, double h) : width(w), height(h) {}
    double area() const override { return width * height; }
};

int main() {
    // Shape shape; // compile error: cannot instantiate abstract class Shape
    Rectangle rectangle{4.0, 5.0};
    std::cout << rectangle.summary() << '\n';
}
