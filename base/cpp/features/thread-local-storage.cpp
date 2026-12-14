#include <iostream>
#include <thread>

thread_local int counter = 0;

int main() {
    int count_a = 0;
    int count_b = 0;
    std::thread a([&] {
        for (int i = 0; i < 3; ++i) ++counter;
        count_a = counter;
    });
    std::thread b([&] {
        for (int i = 0; i < 7; ++i) ++counter;
        count_b = counter;
    });
    a.join();
    b.join();
    std::cout << count_a << ' ' << count_b << ' ' << counter << '\n';
}
