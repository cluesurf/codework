#include <iostream>

auto makeAdder(int offset) {
    return [offset](int value) {
        return value + offset;
    };
}

int main() {
    auto addSeven = makeAdder(7);
    auto addTen = makeAdder(10);
    std::cout << addSeven(5) << ' ' << addTen(5) << '\n';
}
