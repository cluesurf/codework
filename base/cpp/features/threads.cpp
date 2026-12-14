#include <array>
#include <iostream>
#include <thread>

int main() {
    int left_sum = 0;
    int right_sum = 0;
    std::thread left([&] {
        for (int value : std::array{1, 2, 3}) left_sum += value;
    });
    std::thread right([&] {
        for (int value : std::array{4, 5, 6}) right_sum += value;
    });
    left.join();
    right.join();
    std::cout << (left_sum + right_sum) << '\n';
}
