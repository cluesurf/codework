#include <array>
#include <cstddef>
#include <iostream>

template <typename T, std::size_t N>
struct FixedVec {
    std::array<T, N> items;

    constexpr std::size_t len() const { return N; }
    constexpr const T& head() const requires (N > 0) { return items[0]; }
};

int main() {
    constexpr FixedVec<int, 3> vec{{1, 2, 3}};
    std::cout << "len=" << vec.len() << " head=" << vec.head() << '\n';
}
