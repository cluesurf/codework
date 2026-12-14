def isAllowedRole(role as string) as bool:
    allowed = ("admin", "editor", "viewer")
    return role in allowed

print(isAllowedRole("editor"))  # True
print(isAllowedRole("guest"))   # False
