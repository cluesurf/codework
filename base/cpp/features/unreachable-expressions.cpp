#include <cstdlib>
#include <iostream>
#include <string_view>

std::string_view parityLabel(int n) {
    switch (std::abs(n) % 2) {
        case 0:
            return "even";
        case 1:
            return "odd";
        default:
            __builtin_unreachable();
    }
}

int main() {
    std::cout << parityLabel(4) << ' ' << parityLabel(7) << '\n';
}
