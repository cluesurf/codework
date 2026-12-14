#include <iostream>
#include <string_view>

constexpr std::string_view platform_sep() {
#ifdef _WIN32
    return "\\";
#else
    return "/";
#endif
}

int main() {
    std::cout << platform_sep() << '\n';
}
