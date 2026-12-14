#include <iostream>
#include <stdexcept>
#include <string>

int parse_positive(const std::string& text) {
    int value = std::stoi(text);
    if (value <= 0) throw std::invalid_argument("must be positive");
    return value;
}

int safe_positive(const std::string& text) {
    try {
        return parse_positive(text);
    } catch (const std::exception&) {
        return 0;
    }
}

int main() {
    std::cout << safe_positive("12") << ' ' << safe_positive("-4") << '\n';
}
