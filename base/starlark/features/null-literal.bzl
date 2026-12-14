def display_name(nickname):
    if nickname == None:
        return "guest"
    return nickname

NICKNAME = None
print(display_name(NICKNAME))  # guest
print(display_name("Ada"))     # Ada
