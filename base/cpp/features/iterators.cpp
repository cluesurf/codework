#include <iostream>
#include <ranges>
#include <vector>

int oddSquareSum(const std::vector<int>& numbers) {
    auto pipeline = numbers
        | std::views::filter([](int value) { return value % 2 != 0; })
        | std::views::transform([](int value) { return value * value; });
    int total = 0;
    for (int squared : pipeline) {
        total += squared;
    }
    return total;
}

int main() {
    std::cout << oddSquareSum({1, 2, 3, 4, 5}) << '\n';
}
