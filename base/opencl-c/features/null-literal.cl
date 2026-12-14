static __constant char *display_name(__constant char *nickname) {
    return nickname != NULL ? nickname : "guest";
}

__kernel void null_literal_demo(void) {
    if (get_global_id(0) == 0) {
        __constant char *nickname = NULL;
        printf("%s\n", display_name(nickname));
        printf("%s\n", display_name("Ada"));
    }
}
