#include <iostream>
#include <string_view>
#include <vector>

enum class Role { Admin, Editor, Viewer };

std::vector<std::string_view> permissions(Role role) {
    std::vector<std::string_view> grants;
    switch (role) {
        case Role::Admin:
            grants.push_back("delete");
            [[fallthrough]];
        case Role::Editor:
            grants.push_back("write");
            [[fallthrough]];
        case Role::Viewer:
            grants.push_back("read");
            break;
    }
    return grants;
}

int main() {
    for (auto grant : permissions(Role::Admin)) std::cout << grant << ' ';
    std::cout << "| ";
    for (auto grant : permissions(Role::Viewer)) std::cout << grant << ' ';
    std::cout << '\n';
}
