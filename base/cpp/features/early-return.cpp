#include <iostream>
#include <vector>

int first_even(const std::vector<int>& numbers) {
    for (int value : numbers) {
        if (value % 2 == 0) {
            return value;
        }
    }
    return -1;
}

int main() {
    std::cout << first_even({1, 3, 8, 10}) << ' ' << first_even({1, 3, 5}) << '\n';
}
