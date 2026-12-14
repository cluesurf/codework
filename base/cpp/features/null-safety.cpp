#include <iostream>
#include <optional>
#include <string_view>

std::optional<std::string_view> find_city(std::string_view code) {
    if (code == "BKY") return "Berkeley";
    return std::nullopt;
}

std::string_view city_or_unknown(std::string_view code) {
    return find_city(code).value_or("unknown");
}

int main() {
    std::cout << city_or_unknown("BKY") << '\n' << city_or_unknown("ZZZ") << '\n';
}
