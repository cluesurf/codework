#include <stdio.h>

static int call_counter = 0;

static int get_index(void) {
    call_counter++;
    return 1;
}

static void bump_slot(int counts[], int (*select_index)(void)) {
    counts[select_index()] += 5;
}

int main(void) {
    int counts[] = {10, 20};
    bump_slot(counts, get_index);
    printf("[%d, %d] calls=%d\n", counts[0], counts[1], call_counter);
    return 0;
}
