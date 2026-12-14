#include <iostream>
#include <string_view>

std::string_view display_name(const char* nickname) {
    return nickname != nullptr ? nickname : "guest";
}

int main() {
    const char* nickname = nullptr;
    std::cout << display_name(nickname) << ' ' << display_name("Ada") << '\n';
}
