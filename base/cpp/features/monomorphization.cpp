#include <cstdint>
#include <iostream>

template <typename T>
T add_pair(T left, T right) {
    return left + right;
}

int main() {
    auto int_sum = add_pair<std::int32_t>(4, 7);
    auto float_sum = add_pair<double>(1.5, 3.0);
    std::cout << int_sum << " (" << sizeof(int_sum) << "B) "
              << float_sum << " (" << sizeof(float_sum) << "B)\n";
}
