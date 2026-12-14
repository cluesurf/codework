ALLOWED_ROLES = ("admin", "editor", "viewer")


def is_allowed_role(role: str) -> bool:
    return role in ALLOWED_ROLES


print(is_allowed_role("editor"))
print(is_allowed_role("guest"))
