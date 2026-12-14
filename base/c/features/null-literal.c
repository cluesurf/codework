#include <stddef.h>
#include <stdio.h>

static const char *display_name(const char *nickname) {
    return nickname != NULL ? nickname : "guest";
}

int main(void) {
    const char *nickname = NULL;
    printf("%s\n", display_name(nickname));
    printf("%s\n", display_name("Ada"));
    return 0;
}
