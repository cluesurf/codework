def display_name(nickname):
    if nickname is None:
        return "guest"
    return nickname


nickname = None
assert display_name(nickname) == "guest"
assert display_name("Ada") == "Ada"
assert display_name("") == ""
print(display_name(nickname), display_name("Ada"))
