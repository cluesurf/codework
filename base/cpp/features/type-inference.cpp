#include <array>
#include <iostream>

int main() {
    auto items = std::array{1, 2, 3};
    auto total = 0;
    for (auto value : items) {
        auto doubled = value * 2;
        total += doubled;
    }
    std::cout << total << '\n';
}
