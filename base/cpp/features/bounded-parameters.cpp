#include <concepts>
#include <iostream>
#include <string>

template <std::totally_ordered T>
T largest(const T& first, const T& second) {
    return first < second ? second : first;
}

struct Token {};

int main() {
    // largest(Token{}, Token{}); // compile error: Token does not satisfy std::totally_ordered
    std::cout << largest(7, 12) << ' '
              << largest(std::string{"apple"}, std::string{"pear"}) << '\n';
}
