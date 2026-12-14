type string is int[]

function displayName(string|null nickname) -> (string r):
    if nickname is null:
        return "guest"
    else:
        return nickname

public export method test():
    string|null nickname = null
    assume displayName(nickname) == "guest"
    assume displayName("") == ""
    assume displayName("ada") == "ada"
