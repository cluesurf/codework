import std.stdio : writeln;

bool isAllowedRole(string role) {
    immutable bool[string] allowedRoles = [
        "admin": true,
        "editor": true,
        "viewer": true,
    ];
    return (role in allowedRoles) !is null;
}

void main() {
    writeln(isAllowedRole("editor"), " ", isAllowedRole("guest"));
}
