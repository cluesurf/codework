#include <cstdio>

int main() {
    constexpr int million = 1'000'000;
    static_assert(million == 1000000);
    std::printf("%d %s\n", million, (million == 1000000) ? "true" : "false");
}
