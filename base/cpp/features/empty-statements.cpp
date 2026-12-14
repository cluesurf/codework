#include <iostream>
#include <vector>

int sumNonZero(const std::vector<int>& items) {
    int total = 0;
    for (int item : items) {
        if (item == 0) {
            ;
        } else {
            total += item;
        }
    }
    return total;
}

int main() {
    std::cout << sumNonZero({0, 4, 0, 6}) << ' ' << sumNonZero({0, 0}) << '\n';
}
