#include <stdbool.h>
#include <stdchecked.h>
#include <stdio.h>

int main(void) {
    bool is_ready = true;
    bool has_error = false;
    bool ok = is_ready && !has_error;
    bool bad = !is_ready || has_error;
    bool from_int = (bool)1;
    printf("ok=%d bad=%d from_int=%d\n", ok, bad, from_int);
    return 0;
}
