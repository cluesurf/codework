local allowedRoles = {
    admin = true,
    editor = true,
    viewer = true
};

function isAllowedRole(role) {
    return role in allowedRoles;
}

print(isAllowedRole("editor") + ", " + isAllowedRole("guest") + "\n");
