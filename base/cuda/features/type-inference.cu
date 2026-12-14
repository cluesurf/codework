#include <array>
#include <cstdio>

int main() {
    auto numbers = std::array{1, 2, 3};
    auto total = 0;
    for (auto value : numbers) {
        auto doubled = value * 2;
        total += doubled;
    }
    std::printf("%d\n", total);
}
