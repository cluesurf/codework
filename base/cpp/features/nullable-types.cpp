#include <cstddef>
#include <iostream>
#include <optional>
#include <string_view>

std::optional<std::string_view> findNick(int id) {
    if (id == 1) return "ada";
    return std::nullopt;
}

std::size_t nickLength(int id) {
    if (std::optional<std::string_view> nickname = findNick(id)) {
        return nickname->size();
    }
    return 0;
}

int main() {
    std::cout << nickLength(1) << ' ' << nickLength(9) << '\n';
}
