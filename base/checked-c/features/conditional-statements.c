#include <stdchecked.h>
#include <stdio.h>

void record_sign(int n, array_ptr<nt_array_ptr<const char>> log : count(cap), size_t cap, ptr<size_t> len) _Checked {
    if (*len >= cap) {
        return;
    }
    if (n > 0) {
        log[(*len)++] = "pos";
    } else if (n == 0) {
        log[(*len)++] = "zero";
    } else {
        log[(*len)++] = "neg";
    }
}

int main(void) {
    nt_array_ptr<const char> log _Checked[3] = { NULL, NULL, NULL };
    size_t len = 0;
    record_sign(4, log, 3, &len);
    record_sign(0, log, 3, &len);
    record_sign(-2, log, 3, &len);
    printf("%s %s %s\n", log[0], log[1], log[2]);
    return 0;
}
