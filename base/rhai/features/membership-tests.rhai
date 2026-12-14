fn isAllowedRole(role) {
    role in ["admin", "editor", "viewer"]
}

print(isAllowedRole("editor")); // true
print(isAllowedRole("guest"));  // false
