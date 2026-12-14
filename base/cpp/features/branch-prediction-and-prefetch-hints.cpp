#include <array>
#include <cstddef>
#include <iostream>
#include <span>

int sum_non_zero(std::span<const int> items) {
    int total = 0;
    for (std::size_t i = 0; i < items.size(); ++i) {
        if (i + 8 < items.size()) {
            __builtin_prefetch(&items[i + 8], 0, 3);
        }
        if (items[i] != 0) [[likely]] {
            total += items[i];
        }
    }
    return total;
}

int main() {
    std::array<int, 6> items{3, 0, 5, 2, 0, 10};
    std::cout << sum_non_zero(items) << '\n';
}
