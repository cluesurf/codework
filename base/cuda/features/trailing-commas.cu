#include <array>
#include <cstdio>
#include <string>

// CUDA C++ allows trailing commas in initializer lists and enums (not parameter lists).
enum class Color {
    Red,
    Green,
    Blue,
};

std::string joinTwo(const char* first, const char* second) {
    return std::string{first} + "-" + second;
}

int main() {
    constexpr std::array<const char*, 3> colors = {
        "red",
        "green",
        "blue",
    };
    std::string combined = joinTwo(colors[0], colors[2]);
    std::printf("%zu %s\n", colors.size(), combined.c_str());
}
