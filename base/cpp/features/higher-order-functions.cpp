#include <functional>
#include <iostream>

int apply_twice(const std::function<int(int)>& fn, int value) {
    return fn(fn(value));
}

int main() {
    int result = apply_twice([](int x) { return x + 3; }, 4);
    std::cout << result << '\n';
}
