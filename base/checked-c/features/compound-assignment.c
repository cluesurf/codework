#include <stdchecked.h>
#include <stdio.h>

static int call_counter = 0;

size_t get_index(void) _Checked {
    call_counter += 1;
    return 1;
}

void bump_slot(array_ptr<int> counts : count(len), size_t len) _Checked {
    counts[get_index()] += 5;
}

int main(void) {
    int counts _Checked[3] = { 10, 20, 30 };
    bump_slot(counts, 3);
    printf("slot=%d calls=%d\n", counts[1], call_counter);
    return 0;
}
