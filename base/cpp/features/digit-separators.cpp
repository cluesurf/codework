#include <iostream>

int main() {
    constexpr int million = 1'000'000;
    static_assert(million == 1000000);
    std::cout << std::boolalpha << (million == 1000000) << '\n';
}
