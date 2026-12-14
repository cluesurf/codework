#include <iostream>
#include <string_view>

template <typename T>
struct TypeLabel {
    static constexpr std::string_view name = "value";
};

template <typename T>
struct TypeLabel<T*> {
    static constexpr std::string_view name = "pointer";
};

int main() {
    std::cout << TypeLabel<int>::name << ' ' << TypeLabel<int*>::name << '\n';
}
