#include <cstddef>
#include <iostream>

template <typename... Ts>
constexpr std::size_t count_types(Ts...) {
    return sizeof...(Ts);
}

int main() {
    std::cout << count_types(1, "a", true) << ' ' << count_types() << '\n';
}
