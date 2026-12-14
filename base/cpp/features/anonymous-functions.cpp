#include <iostream>

auto make_adder(int step) {
    return [step](int value) { return value + step; };
}

int main() {
    auto add_five = make_adder(5);
    std::cout << add_five(7) << '\n';
}
