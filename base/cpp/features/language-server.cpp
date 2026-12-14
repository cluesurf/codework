// Export compile_commands.json for clangd LSP hover and go-to-definition:
// cmake -B build -DCMAKE_EXPORT_COMPILE_COMMANDS=ON && clangd --compile-commands-dir=build
#include <iostream>
#include <string>
#include <string_view>

std::string greet(std::string_view name) {
    return "Hello, " + std::string{name} + "!";
}

int main() {
    std::cout << greet("Ada") << '\n';
}
