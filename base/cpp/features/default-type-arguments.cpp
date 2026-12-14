#include <iostream>
#include <string>

template <typename T = std::string>
struct Container {
    T value;
};

int main() {
    Container<> text{"ready"};
    Container<int> number{42};
    std::cout << text.value << ' ' << number.value << '\n';
}
