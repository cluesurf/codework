#include <iostream>
#include <string_view>

namespace json_parser {
    std::string_view parse(std::string_view) { return "json_ok"; }
}

namespace toml_parser {
    std::string_view parse(std::string_view) { return "toml_ok"; }
}

int main() {
    constexpr auto parse_json = &json_parser::parse;
    constexpr auto parse_toml = &toml_parser::parse;
    std::cout << parse_json("{}") << ' ' << parse_toml("a = 1") << '\n';
}
