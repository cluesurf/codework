#include <stdbool.h>
#include <stdio.h>

static const char *process(bool ok1, bool ok2) {
    const char *status = "ok+cleaned";
    if (!ok1) {
        status = "err1+cleaned";
        goto cleanup;
    }
    if (!ok2) {
        status = "err2+cleaned";
        goto cleanup;
    }
cleanup:
    return status;
}

int main(void) {
    printf("%s | %s\n", process(true, true), process(false, true));
    return 0;
}
