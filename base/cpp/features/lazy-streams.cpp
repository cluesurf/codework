#include <iostream>
#include <ranges>
#include <vector>

std::vector<int> firstEvenNaturals(int count) {
    auto stream = std::views::iota(1)
        | std::views::filter([](int value) { return value % 2 == 0; })
        | std::views::take(count);
    std::vector<int> result;
    for (int value : stream) {
        result.push_back(value);
    }
    return result;
}

int main() {
    for (int value : firstEvenNaturals(4)) {
        std::cout << value << ' ';
    }
    std::cout << '\n';
}
