#include <array>
#include <iostream>
#include <string>
#include <string_view>

// C++ permits trailing commas in initializer lists and enums (not parameter lists).
enum class Color {
    Red,
    Green,
    Blue,
};

std::string joinTwo(std::string_view first, std::string_view second) {
    return std::string{first} + "-" + std::string{second};
}

int main() {
    constexpr std::array<std::string_view, 3> colors{
        "red",
        "green",
        "blue",
    };
    std::cout << colors.size() << ' ' << joinTwo(colors[0], colors[2]) << '\n';
}
