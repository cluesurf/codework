#include <cstdio>
#include <string>
#include <utility>

std::size_t consume(std::string&& text) {
    std::string owned = std::move(text);
    return owned.size();
}

int main() {
    std::string ownedText = "hello";
    std::size_t length = consume(std::move(ownedText));
    std::printf("%zu\n", length);
}
