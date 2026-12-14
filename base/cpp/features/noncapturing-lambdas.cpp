#include <iostream>

int main() {
    int bonus = 5;
    auto doubleValue = [](int value) { return value * 2; };
    int (*rawFunctionPointer)(int) = doubleValue;
    // auto invalid = [](int value) { return value + bonus; }; // compile error: bonus not captured
    std::cout << rawFunctionPointer(7) << " (bonus=" << bonus << ")\n";
}
