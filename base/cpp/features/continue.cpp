#include <iostream>
#include <vector>

int sum_positive(const std::vector<int>& items) {
    int total = 0;
    for (int item : items) {
        if (item < 0) {
            continue;
        }
        total += item;
    }
    return total;
}

int main() {
    std::cout << sum_positive({3, -1, 4, -2, 5}) << ' '
              << sum_positive({-5, -1}) << '\n';
}
