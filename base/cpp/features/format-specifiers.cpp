#include <format>
#include <iostream>
#include <string>
#include <string_view>

std::string formatRow(std::string_view label, double value) {
    return std::format("{:<6}={:.2f}", label, value);
}

int main() {
    std::cout << formatRow("pi", 3.14159) << '\n'
              << formatRow("e", 2.71828) << '\n';
}
