#include <functional>
#include <iostream>
#include <vector>

int addOne(int value) { return value + 1; }
int square(int value) { return value * value; }

int applyAll(const std::vector<std::function<int(int)>>& operations, int value) {
    for (const auto& operation : operations) {
        value = operation(value);
    }
    return value;
}

int main() {
    std::vector<std::function<int(int)>> pipeline{addOne, square};
    std::cout << applyAll(pipeline, 3) << '\n';
}
