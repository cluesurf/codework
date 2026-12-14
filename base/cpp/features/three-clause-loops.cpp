#include <iostream>

int sum_powers_below(int limit) {
    int total = 0;
    for (int x = 1; x < limit; x *= 2) {
        total += x;
    }
    return total;
}

int main() {
    std::cout << sum_powers_below(100) << ' ' << sum_powers_below(10) << '\n';
}
