#include <iostream>
#include <source_location>
#include <string>

std::string assertPositive(
    int value,
    std::source_location caller = std::source_location::current()
) {
    if (value <= 0) {
        return std::string{caller.file_name()} + ":" + std::to_string(caller.line()) + " failed";
    }
    return std::string{caller.file_name()} + ":" + std::to_string(caller.line());
}

int main() {
    std::cout << assertPositive(5) << '\n';
}
