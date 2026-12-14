#include <stdchecked.h>
#include <stdbool.h>
#include <stdio.h>

int process(bool ok1, bool ok2) _Checked {
    int status = -1;
    if (!ok1) {
        goto cleanup;
    }
    if (!ok2) {
        goto cleanup;
    }
    status = 0;
cleanup:
    return status;
}

int main(void) {
    printf("%d %d\n", process(true, false), process(true, true));
    return 0;
}
