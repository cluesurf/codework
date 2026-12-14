#include <compare>
#include <iostream>
#include <string_view>

std::string_view label(std::strong_ordering order) {
    if (order < 0) return "less (-1)";
    if (order > 0) return "greater (1)";
    return "equal (0)";
}

int main() {
    std::cout << label(3 <=> 7) << '\n' << label(5 <=> 5) << '\n' << label(9 <=> 2) << '\n';
}
