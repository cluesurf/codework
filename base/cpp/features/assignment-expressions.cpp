#include <cstddef>
#include <iostream>
#include <string_view>
#include <vector>

int countLongWords(const std::vector<std::string_view>& words) {
    int count = 0;
    std::size_t length = 0;
    for (std::string_view word : words) {
        if ((length = word.size()) > 3) {
            ++count;
        }
    }
    return count;
}

int main() {
    std::cout << countLongWords({"cat", "apple", "dog", "banana"}) << ' '
              << countLongWords({"a", "to", "be"}) << '\n';
}
