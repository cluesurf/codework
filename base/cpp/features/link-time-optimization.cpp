// Compile separate translation units and inline across them with LTO:
// clang++ -O2 -flto -c math_unit.cpp main_unit.cpp
// clang++ -flto math_unit.o main_unit.o -o app && ./app
#include <iostream>

int double_val(int value) {
    return value * 2;
}

int main() {
    std::cout << double_val(21) << '\n';
}
