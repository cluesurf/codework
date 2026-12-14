#include <iostream>

struct LinearScale {
    int factor;
    int offset;

    int operator()(int input) const {
        return factor * input + offset;
    }
};

int main() {
    LinearScale scale{3, 2};
    std::cout << scale(5) << ' ' << scale(0) << '\n';
}
