#include <iostream>
#include <string>
#include <string_view>

std::string describe(int value) { return "int: " + std::to_string(value); }
std::string describe(std::string_view value) { return "text: " + std::string(value); }
std::string describe(int first, int second) { return "pair: " + std::to_string(first + second); }

int main() {
    std::cout << describe(42) << '\n' << describe("hi") << '\n' << describe(3, 4) << '\n';
}
