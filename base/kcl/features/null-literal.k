nickname: str | None = None

displayName = lambda value: str | None -> str {
    value if value != None else "guest"
}

assert displayName(nickname) == "guest"
assert displayName("Ada") == "Ada"
assert displayName("") == ""
