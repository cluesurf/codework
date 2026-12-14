#include <cstdio>

int main() {
    int bonus = 5;
    (void)bonus;

    // Empty capture list [] guarantees zero closure state and forbids capturing bonus.
    auto doubleValue = [](int value) { return value * 2; };
    int (*functionPointer)(int) = doubleValue;
    // auto invalid = [](int value) { return value + bonus; }; // Compile error

    std::printf("%d\n", functionPointer(7));
}
