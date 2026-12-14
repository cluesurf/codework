#include <cstdio>
#include <string_view>
#include <vector>

std::size_t totalChars(const std::vector<std::string_view>& words) {
    std::size_t total = 0;
    for (std::string_view word : words) {
        total += word.size();
    }
    return total;
}

int main() {
    std::printf("%zu %zu\n", totalChars({"ant", "bear", "cat"}), totalChars({}));
}
