#include <iostream>

constexpr int base = 10;

int addBase(int x) {
    return x + base;
}

int callWithLocalShadow() {
    int base = 100;
    int result = addBase(5);
    std::cout << "caller base=" << base << ", addBase(5)=" << result << '\n';
    return result;
}

int main() {
    callWithLocalShadow();
}
