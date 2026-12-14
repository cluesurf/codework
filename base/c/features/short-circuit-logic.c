#include <stdbool.h>
#include <stdio.h>

static int probe_count = 0;

static bool safe_divides(int divisor, int dividend) {
    return divisor != 0 && (dividend % divisor == 0);
}

static bool probe_side_effect(void) {
    probe_count++;
    return true;
}

int main(void) {
    bool div_ok = safe_divides(0, 10);
    bool skipped = true || probe_side_effect();
    printf("%d %d probes=%d\n", div_ok, skipped, probe_count);
    return 0;
}
