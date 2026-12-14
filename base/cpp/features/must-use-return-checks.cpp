#include <expected>
#include <iostream>
#include <string_view>

[[nodiscard]] std::expected<bool, std::string_view> save_record(int id) {
    if (id <= 0) return std::unexpected("invalid id");
    return true;
}

int main() {
    // A bare call `save_record(1);` triggers a -Wunused-result diagnostic.
    auto status = save_record(1);
    std::cout << "saved=" << status.value_or(false) << '\n';
}
