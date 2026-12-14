#include <array>
#include <cstdio>

int summarize() {
    auto count = 42;
    auto scores = std::array{1.5, 2.5};
    return count + static_cast<int>(scores.size());
}

int main() {
    std::printf("%d\n", summarize());
}
