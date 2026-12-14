static __constant char *platform_sep(void) {
#if defined(_WIN32)
    return "\\";
#else
    return "/";
#endif
}

__kernel void conditional_compilation_demo(void) {
    if (get_global_id(0) == 0) {
        printf("%s\n", platform_sep());
    }
}
