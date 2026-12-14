#include <stdchecked.h>
#include <stdio.h>

enum Role { ROLE_ADMIN, ROLE_EDITOR, ROLE_VIEWER };

size_t permissions(enum Role role, array_ptr<nt_array_ptr<const char>> out : count(3)) _Checked {
    size_t n = 0;
    switch (role) {
        case ROLE_ADMIN:
            out[n++] = "delete";
            /* fall through */
        case ROLE_EDITOR:
            out[n++] = "write";
            /* fall through */
        case ROLE_VIEWER:
            out[n++] = "read";
            break;
    }
    return n;
}

int main(void) {
    nt_array_ptr<const char> perms _Checked[3] = { NULL, NULL, NULL };
    size_t count = permissions(ROLE_ADMIN, perms);
    printf("%zu: %s %s %s\n", count, perms[0], perms[1], perms[2]);
    return 0;
}
