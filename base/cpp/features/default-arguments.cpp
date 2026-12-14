#include <iostream>
#include <string>
#include <string_view>

std::string greet(std::string_view name, std::string_view punctuation = "!") {
    return "Hello, " + std::string(name) + std::string(punctuation);
}

int main() {
    std::cout << greet("Ada") << '\n' << greet("Ada", "?") << '\n';
}
