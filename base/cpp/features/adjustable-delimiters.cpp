#include <iostream>
#include <string_view>

int main() {
    constexpr std::string_view quoted = R"raw(she said "it's #ok#")raw";
    std::cout << quoted << " (length=" << quoted.size() << ")\n";
}
