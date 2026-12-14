#include <stdatomic.h>
#include <stdbool.h>
#include <stdio.h>

static int payload = 0;
static _Atomic bool ready = false;

void publish(void) {
    payload = 42;
    atomic_store_explicit(&ready, true, memory_order_release);
}

int consume(void) {
    while (!atomic_load_explicit(&ready, memory_order_acquire)) {}
    return payload;
}

int main(void) {
    publish();
    printf("%d\n", consume());
    return 0;
}
