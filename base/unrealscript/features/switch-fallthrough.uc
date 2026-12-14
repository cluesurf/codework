class RolePermissions extends Object;

function array<string> Permissions(string Role) {
    local array<string> Allowed;
    switch (Role) {
        case "admin":
            Allowed.AddItem("delete");
        case "editor":
            Allowed.AddItem("write");
        case "viewer":
            Allowed.AddItem("read");
            break;
    }
    return Allowed;
}
