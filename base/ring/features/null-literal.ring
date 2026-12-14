nickname = NULL

func display_name(name)
    if isnull(name)
        return "guest"
    ok
    return name

see display_name(nickname) + nl
see display_name("Ada") + nl
