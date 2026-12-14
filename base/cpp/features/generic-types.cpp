#include <iostream>
#include <span>
#include <string_view>

template <typename T>
T first_or_default(std::span<const T> items, T fallback) {
    return items.empty() ? fallback : items.front();
}

int main() {
    const int numbers[] = {10, 20};
    std::cout << first_or_default<int>(numbers, 0) << ' '
              << first_or_default<std::string_view>({}, "none") << '\n';
}
