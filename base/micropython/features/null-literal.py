def display_name(nickname):
    if nickname is None:
        return "guest"
    return nickname


nickname = None
print(display_name(nickname))
print(display_name("Ada"))
print(repr(display_name("")))
