#include <cstddef>
#include <iostream>
#include <string_view>
#include <type_traits>

template <typename T>
std::size_t stringify_value(const T& value) {
    if constexpr (std::is_convertible_v<T, std::string_view>) {
        return std::string_view{value}.size();
    } else {
        return static_cast<std::size_t>(value + 1);
    }
}

int main() {
    std::cout << stringify_value("hello") << ' ' << stringify_value(10) << '\n';
}
