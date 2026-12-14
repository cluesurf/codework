#include <cstddef>
#include <iostream>
#include <string>
#include <utility>

std::size_t consume(std::string text) {
    return text.size();
}

int main() {
    std::string owned = "hello";
    std::size_t length = consume(std::move(owned));
    std::cout << length << '\n';
}
