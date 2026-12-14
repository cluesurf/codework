#include <iostream>
#include <string_view>
#include <tuple>

template <typename T>
struct Box {
    T value;
};

template <typename... Ts>
auto wrap_each(Ts... values) {
    return std::tuple<Box<Ts>...>{Box<Ts>{values}...};
}

int main() {
    auto wrapped = wrap_each(1, std::string_view{"two"}, true);
    std::cout << std::get<0>(wrapped).value << ' '
              << std::get<1>(wrapped).value << ' '
              << std::boolalpha << std::get<2>(wrapped).value << '\n';
}
