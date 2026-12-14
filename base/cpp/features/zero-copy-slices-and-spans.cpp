#include <array>
#include <iostream>
#include <span>

int main() {
    std::array<int, 5> data{10, 20, 30, 40, 50};
    std::span<const int> middle = std::span{data}.subspan(1, 3);
    int sum = 0;
    for (int value : middle) sum += value;
    std::cout << "sum=" << sum << " zero_copy=" << std::boolalpha << (&middle[0] == &data[1]) << '\n';
}
