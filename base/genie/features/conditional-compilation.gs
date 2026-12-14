[indent=4]

def platform_sep () : string
#if WINDOWS
    return "\\"
#else
    return "/"
#endif

init
    print ("%s", platform_sep ())
