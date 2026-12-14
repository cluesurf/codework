array(string) permissions(string role) {
    array(string) granted = ({});
    switch (role) {
    case "admin":
        granted += ({ "delete" });
    case "editor":
        granted += ({ "write" });
    case "viewer":
        granted += ({ "read" });
        break;
    }
    return granted;
}

int main() {
    write("%O %O\n", permissions("admin"), permissions("viewer"));
    return 0;
}
