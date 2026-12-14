#include <stdio.h>

enum Role { ROLE_ADMIN, ROLE_EDITOR, ROLE_VIEWER };

static int permissions(enum Role role, const char *out[]) {
    int count = 0;
    switch (role) {
    case ROLE_ADMIN:
        out[count++] = "delete";
    case ROLE_EDITOR:
        out[count++] = "write";
    case ROLE_VIEWER:
        out[count++] = "read";
        break;
    }
    return count;
}

int main(void) {
    const char *out[3];
    int n = permissions(ROLE_ADMIN, out);
    for (int i = 0; i < n; i++) printf("%s ", out[i]);
    return 0;
}
