#include <iostream>
#include <span>
#include <vector>

int sum_slice(std::span<const int> values) {
    int total = 0;
    for (int value : values) total += value;
    return total;
}

int main() {
    std::vector<int> values{2, 4, 6};
    int total = sum_slice(values);
    values.push_back(8);
    std::cout << "sum=" << total << " len=" << values.size() << '\n';
}
