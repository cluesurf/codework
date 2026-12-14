[indent=4]

def display_name (nickname : string?) : string
    if nickname == null
        return "guest"
    return nickname

init
    nickname : string? = null
    print ("%s, %s", display_name (nickname), display_name (""))
