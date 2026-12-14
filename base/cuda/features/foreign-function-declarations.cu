#include <cstdint>
#include <cstdio>

extern "C" std::int32_t abs(std::int32_t value);

int main() {
    std::printf("%d %d\n", abs(-42), abs(17));
}
