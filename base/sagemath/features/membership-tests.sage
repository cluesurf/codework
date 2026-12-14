ALLOWED_ROLES = ["admin", "editor", "viewer"]


def is_allowed_role(role):
    return role in ALLOWED_ROLES


assert is_allowed_role("editor") is True
assert is_allowed_role("guest") is False
print(is_allowed_role("editor"), is_allowed_role("guest"))
