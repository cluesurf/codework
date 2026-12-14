#import <Foundation/Foundation.h>
#include <pthread.h>
#include <stdatomic.h>

static int payload = 0;
static _Atomic bool ready = false;

static void *producer(void *context) {
    (void)context;
    payload = 42;
    atomic_store_explicit(&ready, true, memory_order_release);
    return NULL;
}

int main(void) {
    @autoreleasepool {
        pthread_t thread;
        pthread_create(&thread, NULL, producer, NULL);
        while (!atomic_load_explicit(&ready, memory_order_acquire)) {}
        printf("%d\n", payload);
        pthread_join(thread, NULL);
    }
    return 0;
}
