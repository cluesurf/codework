function permissions(role) {
    local granted = [];
    switch (role) {
        case "admin":
            granted.append("delete");
        case "editor":
            granted.append("write");
        case "viewer":
            granted.append("read");
    }
    return granted;
}

local p = permissions("admin");
print(p[0] + "," + p[1] + "," + p[2] + "\n");
