let allowedRoles = ["admin", "editor", "viewer"]

func isAllowedRole(_ role: String) -> Bool {
    allowedRoles.contains(role)
}

print(isAllowedRole("editor"))
print(isAllowedRole("guest"))
