// Nullable string? prevents dereferencing until nil is handled
def find_nick(id: int) -> string?:
    if id == 1:
        return "ada"
    return nil

def nick_length(id: int) -> int:
    let nick = find_nick(id)
    if nick:
        return nick.length
    return 0

assert nick_length(1) == 3 and nick_length(9) == 0
print([nick_length(1), nick_length(9)])
