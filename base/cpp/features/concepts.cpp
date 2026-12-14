#include <concepts>
#include <iostream>
#include <string>

template <typename T>
concept Addable = requires(T a, T b) {
    { a + b } -> std::convertible_to<T>;
};

template <Addable T>
T combine(T left, T right) {
    return left + right;
}

struct EmptyTag {};

int main() {
    // combine(EmptyTag{}, EmptyTag{}) fails compile-time concept check: Addable not satisfied.
    std::cout << combine(4, 9) << ' ' << combine(std::string{"hi"}, std::string{"!"}) << '\n';
}
