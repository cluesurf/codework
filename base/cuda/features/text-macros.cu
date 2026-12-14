#include <cstdio>

#define MAX_VALUE(a, b) (((a) > (b)) ? (a) : (b))

int main() {
    std::printf("%d %d\n", MAX_VALUE(10, 25), MAX_VALUE(3 + 4, 6));
}
