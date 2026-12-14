#include <cstdio>

#define DECLARE_COUNTER(name) int counter_##name = 0

int main() {
    DECLARE_COUNTER(hits);
    ++counter_hits;
    std::printf("%d\n", counter_hits);
}
