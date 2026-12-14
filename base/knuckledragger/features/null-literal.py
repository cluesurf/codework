def display_name(nickname: str | None) -> str:
    if nickname is None:
        return "guest"
    return nickname


nickname: str | None = None
assert display_name(nickname) == "guest"
assert display_name("") == ""
