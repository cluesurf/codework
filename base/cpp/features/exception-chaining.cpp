#include <exception>
#include <iostream>
#include <stdexcept>
#include <string>

struct ParseError : std::runtime_error { using std::runtime_error::runtime_error; };
struct ConfigError : std::runtime_error { using std::runtime_error::runtime_error; };

int loadConfigPort(const std::string& text) {
    try {
        try { return std::stoi(text); }
        catch (const std::exception&) { throw ParseError{"invalid integer: " + text}; }
    } catch (const ParseError&) {
        std::throw_with_nested(ConfigError{"failed to load config port"});
    }
}

int main() {
    std::cout << loadConfigPort("8080") << '\n';
    try {
        loadConfigPort("abc");
    } catch (const ConfigError& error) {
        std::cout << error.what();
        try { std::rethrow_if_nested(error); }
        catch (const ParseError& cause) { std::cout << " <- " << cause.what() << '\n'; }
    }
}
