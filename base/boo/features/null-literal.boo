def displayName(nickname as string) as string:
    if nickname is null:
        return "guest"
    return nickname

nickname as string = null
emptyResult = displayName("")
print(displayName(nickname))  # guest
print(displayName("Ada"))     # Ada
print("empty='$(emptyResult)'")
