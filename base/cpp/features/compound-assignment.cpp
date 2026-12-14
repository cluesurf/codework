#include <cstddef>
#include <iostream>
#include <vector>

template <typename IndexFn>
void bumpSlot(std::vector<int>& counts, IndexFn getIndex) {
    counts[getIndex()] += 5;
}

int main() {
    std::vector<int> counts{10, 20};
    int callCounter = 0;
    bumpSlot(counts, [&]() -> std::size_t {
        ++callCounter;
        return 1;
    });
    std::cout << counts[0] << ' ' << counts[1] << " calls=" << callCounter << '\n';
}
