#include <cstddef>
#include <iostream>
#include <string>
#include <vector>

std::size_t total_chars(const std::vector<std::string>& words) {
    std::size_t total = 0;
    for (const std::string& word : words) {
        total += word.size();
    }
    return total;
}

int main() {
    std::cout << total_chars({"ant", "bear", "cat"}) << ' ' << total_chars({}) << '\n';
}
