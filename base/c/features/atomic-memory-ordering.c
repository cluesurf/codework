#include <pthread.h>
#include <stdatomic.h>
#include <stdbool.h>
#include <stdio.h>

static int payload = 0;
static atomic_bool ready = false;

static void *producer(void *unused) {
    (void)unused;
    payload = 42;
    atomic_store_explicit(&ready, true, memory_order_release);
    return NULL;
}
static void *consumer(void *unused) {
    (void)unused;
    while (!atomic_load_explicit(&ready, memory_order_acquire)) {}
    printf("payload=%d\n", payload);
    return NULL;
}
int main(void) {
    pthread_t producer_thread, consumer_thread;
    pthread_create(&consumer_thread, NULL, consumer, NULL);
    pthread_create(&producer_thread, NULL, producer, NULL);
    pthread_join(producer_thread, NULL);
    pthread_join(consumer_thread, NULL);
    return 0;
}
