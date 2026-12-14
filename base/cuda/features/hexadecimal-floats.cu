#include <cstdio>

int main() {
    constexpr double exactHalfPlus = 0x1.8p-1;
    constexpr double sixteen = 0x1.0p4;
    static_assert(exactHalfPlus == 0.75);
    static_assert(sixteen == 16.0);
    std::printf("%.2f %.1f %s\n", exactHalfPlus, sixteen, (exactHalfPlus == 0.75) ? "true" : "false");
}
