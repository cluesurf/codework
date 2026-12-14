#include <iostream>
#include <type_traits>

int main() {
    bool isReady = true;
    bool hasError = false;
    static_assert(std::is_same_v<decltype(true), bool>);

    bool canRun = isReady && !hasError;
    bool blocked = !isReady || hasError;
    bool fromInteger = static_cast<bool>(1);

    std::cout << std::boolalpha << canRun << ' ' << blocked << ' '
              << (false || (3 > 5)) << ' ' << fromInteger << '\n';
}
