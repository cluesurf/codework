#include <array>
#include <cstdio>

using UnaryTransform = int (*)(int);

int addOne(int value) { return value + 1; }
int square(int value) { return value * value; }

int applyAll(const std::array<UnaryTransform, 2>& steps, int initial) {
    int current = initial;
    for (UnaryTransform step : steps) {
        current = step(current);
    }
    return current;
}

int main() {
    std::array<UnaryTransform, 2> pipeline = {addOne, square};
    std::printf("%d\n", applyAll(pipeline, 3));
}
