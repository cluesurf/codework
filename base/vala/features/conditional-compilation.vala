string platform_sep () {
#if WINDOWS
    return "\\";
#else
    return "/";
#endif
}

void main () {
    print ("%s\n", platform_sep ());
}
