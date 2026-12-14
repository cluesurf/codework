#include <iostream>
#include <string_view>

int main() {
    constexpr std::string_view rawPath = R"(C:\users\ada\notes.txt)";
    std::cout << rawPath << '\n';
}
