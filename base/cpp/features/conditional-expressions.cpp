#include <iostream>
#include <string_view>

std::string_view classify(int temperature) {
    const std::string_view tier =
        temperature >= 30 ? "hot" : (temperature >= 15 ? "mild" : "cold");
    return tier;
}

int main() {
    std::cout << classify(32) << ' ' << classify(20) << ' ' << classify(5) << '\n';
}
