#include <cstddef>
#include <cstdio>

int main() {
    const int values[] = {10, 20, 30, 40};
    const int* pointer = &values[0];
    int third = *(pointer + 2);
    std::ptrdiff_t distance = (pointer + 3) - pointer;
    std::printf("%d %td\n", third, distance);
}
