nickname: str | None = None


def display_name(name: str | None) -> str:
    if name is None:
        return "guest"
    return name


assert display_name(nickname) == "guest"
assert display_name("") == ""
assert display_name("Ada") == "Ada"
print(display_name(nickname), display_name("Ada"))
