// Format deterministically with LLVM clang-format:
// clang-format -style=LLVM -i greet.cpp
#include <iostream>
#include <string>
#include <string_view>

std::string greet(std::string_view name) {
    return "Hello, " + std::string{name} + "!";
}

int main() {
    std::cout << greet("Ada") << '\n';
}
