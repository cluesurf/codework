function permissions(role) {
    var perms = [];
    switch (role) {
        case "admin":
            array_push(perms, "delete");
        case "editor":
            array_push(perms, "write");
        case "viewer":
            array_push(perms, "read");
            break;
    }
    return perms;
}
