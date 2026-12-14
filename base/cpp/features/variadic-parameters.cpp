#include <iostream>

template <typename... Values>
int sumAll(Values... values) {
    return (0 + ... + values);
}

int main() {
    std::cout << sumAll(1, 2, 3, 4) << ' ' << sumAll() << '\n';
}
