#include <concepts>
#include <iostream>

template <typename T>
concept Container = requires(const T& box) {
    typename T::Item;
    { box.get() } -> std::same_as<typename T::Item>;
};

struct IntBox {
    using Item = int;
    int value;
    Item get() const { return value; }
};

template <Container C>
typename C::Item unwrap(const C& box) {
    return box.get();
}

int main() {
    std::cout << unwrap(IntBox{42}) << '\n';
}
