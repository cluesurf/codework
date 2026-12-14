#include <cstdio>
#include <vector>

template <typename T>
auto inspectSize(const T& value) -> decltype(static_cast<int>(value.size())) {
    return static_cast<int>(value.size());
}

int inspectSize(...) {
    return -1;
}

int main() {
    std::vector<int> values = {10, 20, 30};
    std::printf("%d %d\n", inspectSize(values), inspectSize(42));
}
