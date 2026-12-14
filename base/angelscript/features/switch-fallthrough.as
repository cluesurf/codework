enum Role { Admin, Editor, Viewer }

array<string> permissions(Role role) {
    array<string> granted;
    switch (role) {
        case Role::Admin:
            granted.insertLast("delete");
        case Role::Editor:
            granted.insertLast("write");
        case Role::Viewer:
            granted.insertLast("read");
            break;
    }
    return granted;
}

void main() {
    array<string> perms = permissions(Role::Admin);
    print(perms[0] + "," + perms[1] + "," + perms[2] + "\n");
}
