#include <iostream>

template <typename... Ts>
constexpr auto sum_all(Ts... values) {
    return (0 + ... + values);
}

template <typename... Bs>
constexpr bool all_true(Bs... flags) {
    return (... && flags);
}

int main() {
    std::cout << sum_all(1, 2, 3, 4) << ' ' << sum_all() << ' '
              << std::boolalpha << all_true() << '\n';
}
