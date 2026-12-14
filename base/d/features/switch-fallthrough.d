import std.stdio : writeln;

string[] permissions(string role) {
    string[] allowed;
    switch (role) {
        case "admin":
            allowed ~= "delete";
            goto case;
        case "editor":
            allowed ~= "write";
            goto case;
        case "viewer":
            allowed ~= "read";
            break;
        default:
            break;
    }
    return allowed;
}

void main() {
    writeln(permissions("admin"));
    writeln(permissions("viewer"));
}
