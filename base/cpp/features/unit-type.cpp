#include <iostream>
#include <variant>

std::monostate recordPing() {
    return std::monostate{};
}

bool verifyUnit() {
    std::monostate done = recordPing();
    return done == std::monostate{};
}

int main() {
    std::cout << std::boolalpha << verifyUnit() << '\n';
}
