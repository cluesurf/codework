#include <array>
#include <cstddef>
#include <iostream>
#include <stdexcept>

int readAt(const std::array<int, 3>& numbers, std::size_t index) {
    return numbers.at(index);
}

int main() {
    constexpr std::array<int, 3> numbers{10, 20, 30};
    std::cout << readAt(numbers, 2) << '\n';
    try {
        std::cout << readAt(numbers, 5) << '\n';
    } catch (const std::out_of_range& error) {
        std::cout << "bounds_error: " << error.what() << '\n';
    }
}
