#include <array>
#include <iostream>
#include <span>

int sumSlice(std::span<const int> values) {
    int total = 0;
    for (int value : values) total += value;
    return total;
}

int main() {
    std::array<int, 5> items{10, 20, 30, 40, 50};
    std::span<const int> middle = std::span{items}.subspan(1, 3);
    std::cout << sumSlice(middle) << '\n';
}
