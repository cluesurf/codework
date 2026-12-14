[indent=4]

def find_nick (id : int) : string?
    if id == 1
        return "ada"
    return null

def nick_length (id : int) : int
    nick : string? = find_nick (id)
    if nick == null
        return 0
    return nick.length

init
    print ("%d %d", nick_length (1), nick_length (9))
