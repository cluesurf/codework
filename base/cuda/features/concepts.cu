#include <concepts>
#include <cstdio>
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
    // combine(EmptyTag{}, EmptyTag{}); // Compile error: constraint Addable not satisfied
    std::printf("%d %s\n", combine(4, 9), combine(std::string{"hi"}, std::string{"!"}).c_str());
}
