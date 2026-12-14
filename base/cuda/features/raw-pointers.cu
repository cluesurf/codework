#include <cstdio>

int main() {
    int count = 10;
    int* pointer = &count;
    *pointer = 25;
    std::printf("%d\n", count);
}
