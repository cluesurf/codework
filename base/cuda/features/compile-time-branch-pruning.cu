#include <cstdio>
#include <string>
#include <type_traits>

template <typename T>
auto stringifyValue(const T& value) {
    if constexpr (std::is_same_v<T, std::string>) {
        return value.size();
    } else {
        return value + 1;
    }
}

int main() {
    auto wordLength = stringifyValue(std::string{"hello"});
    auto incremented = stringifyValue(10);
    std::printf("%zu %d\n", wordLength, incremented);
}
