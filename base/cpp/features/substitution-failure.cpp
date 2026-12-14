#include <iostream>
#include <utility>
#include <vector>

template <typename T, typename = decltype(std::declval<const T&>().size())>
int inspect_size_impl(const T& value, int) {
    return static_cast<int>(value.size());
}

template <typename T>
int inspect_size_impl(const T&, long) {
    return -1;
}

template <typename T>
int inspect_size(const T& value) {
    return inspect_size_impl(value, 0);
}

int main() {
    std::vector<int> items{10, 20, 30};
    std::cout << inspect_size(items) << ' ' << inspect_size(42) << '\n';
}
