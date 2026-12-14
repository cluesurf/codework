#include <iostream>
#include <string_view>
#include <tuple>

int main() {
    std::tuple<std::string_view, int> record{"Ada", 1843};
    std::cout << std::get<0>(record) << ' ' << std::get<1>(record) << '\n';
}
