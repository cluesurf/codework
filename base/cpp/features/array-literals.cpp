#include <array>
#include <cstddef>
#include <iostream>
#include <tuple>

std::tuple<std::size_t, int, int> inspectPrimes() {
    constexpr std::array primes{2, 3, 5, 7, 11};
    return {primes.size(), primes.front(), primes.back()};
}

int main() {
    auto [length, first, last] = inspectPrimes();
    std::cout << '(' << length << ", " << first << ", " << last << ")\n";
}
