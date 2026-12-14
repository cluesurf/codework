func parsePositive(text)
    value = 0 + text
    if value <= 0
        raise("expected positive number")
    ok
    return value

func safeParse(text)
    try
        return parsePositive(text)
    catch
        return 0
    done

see safeParse("-4") + nl
see safeParse("12") + nl
