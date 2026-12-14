#include <charconv>
#include <expected>
#include <iostream>
#include <string_view>

std::expected<int, std::string_view> parse_port(std::string_view text) {
    int port = 0;
    auto [ptr, ec] = std::from_chars(text.data(), text.data() + text.size(), port);
    if (ec != std::errc{} || ptr != text.data() + text.size()) {
        return std::unexpected("invalid port");
    }
    if (port < 1 || port > 65535) {
        return std::unexpected("out of range");
    }
    return port;
}

int main() {
    for (std::string_view raw : {"8080", "0", "abc"}) {
        auto parsed = parse_port(raw);
        if (parsed) {
            std::cout << raw << " -> Ok(" << *parsed << ")\n";
        } else {
            std::cout << raw << " -> Err(" << parsed.error() << ")\n";
        }
    }
}
