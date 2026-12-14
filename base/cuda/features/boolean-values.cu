#include <cstdio>
#include <type_traits>

int main() {
    bool isReady = true;
    bool hasError = false;
    bool canRun = isReady && !hasError;
    bool blocked = !isReady || hasError;
    bool comparison = false || (3 > 5);
    static_assert(std::is_same_v<decltype(true), bool>);
    std::printf("canRun=%d blocked=%d cmp=%d\n", canRun, blocked, comparison);
}
