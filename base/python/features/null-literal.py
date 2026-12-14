def display_name(nickname: str | None) -> str:
    if nickname is None:
        return "guest"
    return nickname


nickname: str | None = None
print(display_name(nickname))
print(display_name("Ada"))
print(repr(display_name("")))
