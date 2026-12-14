#include <cstdio>
#include <string>
#include <vector>

template <typename T>
T firstOrDefault(const std::vector<T>& items, const T& fallback) {
    return items.empty() ? fallback : items.front();
}

int main() {
    int firstNumber = firstOrDefault<int>({10, 20}, 0);
    std::string firstWord = firstOrDefault<std::string>({}, "none");
    std::printf("%d %s\n", firstNumber, firstWord.c_str());
}
