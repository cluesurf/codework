allowedRoles: [str] = ["admin", "editor", "viewer"]

isAllowedRole = lambda role: str -> bool {
    role in allowedRoles
}

assert isAllowedRole("editor") == True
assert isAllowedRole("guest") == False
