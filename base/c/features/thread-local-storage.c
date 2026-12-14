#include <pthread.h>
#include <stdio.h>

static _Thread_local int counter = 0;

struct WorkerTask { int increments; int result; };

static void *runWorker(void *argument) {
    struct WorkerTask *task = (struct WorkerTask *)argument;
    for (int index = 0; index < task->increments; index++) {
        counter++;
    }
    task->result = counter;
    return NULL;
}

int main(void) {
    struct WorkerTask worker_a = {3, 0};
    struct WorkerTask worker_b = {7, 0};
    pthread_t thread_a, thread_b;
    pthread_create(&thread_a, NULL, runWorker, &worker_a);
    pthread_create(&thread_b, NULL, runWorker, &worker_b);
    pthread_join(thread_a, NULL);
    pthread_join(thread_b, NULL);
    printf("A=%d B=%d main=%d\n", worker_a.result, worker_b.result, counter);
    return 0;
}
