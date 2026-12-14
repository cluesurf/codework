ALLOWED_ROLES = ("admin", "editor", "viewer")

def is_allowed_role(role):
    return role in ALLOWED_ROLES

print(is_allowed_role("editor"))  # True
print(is_allowed_role("guest"))   # False
