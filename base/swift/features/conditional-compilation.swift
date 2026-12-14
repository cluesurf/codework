func platformSep() -> String {
    #if os(Windows)
    return "\\"
    #else
    return "/"
    #endif
}

print(platformSep())
