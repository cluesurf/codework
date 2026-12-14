#include <stdchecked.h>
#include <stdbool.h>
#include <stdio.h>

static int probe_count = 0;

bool safe_divides(int divisor, int dividend) _Checked {
    return divisor != 0 && (dividend % divisor == 0);
}

bool probe_side_effect(void) _Checked {
    probe_count += 1;
    return true;
}

int main(void) {
    bool a = safe_divides(0, 10);
    bool b = true || probe_side_effect();
    printf("a=%d b=%d probes=%d\n", a, b, probe_count);
    return 0;
}
