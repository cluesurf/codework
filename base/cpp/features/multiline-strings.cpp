#include <algorithm>
#include <iostream>
#include <string_view>

int main() {
    constexpr std::string_view address = R"(Line 1
Line 2)";
    auto lineCount = 1 + std::count(address.begin(), address.end(), '\n');
    std::cout << address << "\nlines=" << lineCount << '\n';
}
