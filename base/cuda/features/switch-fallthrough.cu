#include <cstdio>
#include <string>
#include <vector>

enum class Role { Admin, Editor, Viewer };

std::vector<std::string> permissions(Role role) {
    std::vector<std::string> grants;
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
    auto admin = permissions(Role::Admin);
    auto viewer = permissions(Role::Viewer);
    std::printf("admin=%zu viewer=%zu\n", admin.size(), viewer.size());
}
