#include <iostream>
#include <vector>

int summarize() {
    auto count = 42;
    auto scores = std::vector{1.5, 2.5};
    return count + static_cast<int>(scores.size());
}

int main() {
    std::cout << summarize() << '\n';
}
