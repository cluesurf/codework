// Nullable reference initialized to nil and distinguished from ""
def display_name(nickname: string?) -> string:
    if nickname:
        return nickname
    return "guest"

var nickname: string? = nil
print(display_name(nickname))  // "guest"
print(display_name(""))        // ""
