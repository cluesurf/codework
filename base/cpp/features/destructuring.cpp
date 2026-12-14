#include <iostream>
#include <string_view>
#include <utility>

struct Point { int x; int y; };

int main() {
    auto [x, y] = Point{3, 4};
    auto [name, score] = std::pair<std::string_view, int>{"Ada", 42};
    std::cout << name << ": (" << x << ", " << y << ") -> " << score << '\n';
}
