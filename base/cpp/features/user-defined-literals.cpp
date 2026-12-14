#include <iostream>

struct Meters {
    long long value;
    constexpr Meters operator+(Meters other) const { return {value + other.value}; }
};

constexpr Meters operator""_km(unsigned long long km) { return {static_cast<long long>(km * 1000)}; }
constexpr Meters operator""_m(unsigned long long m) { return {static_cast<long long>(m)}; }

int main() {
    constexpr auto total = 3_km + 500_m;
    std::cout << (3_km).value << ' ' << total.value << '\n';
}
