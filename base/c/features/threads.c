#include <pthread.h>
#include <stddef.h>
#include <stdio.h>

struct SliceJob { const int *values; size_t count; int total; };

static void *computePartialSum(void *argument) {
    struct SliceJob *job = (struct SliceJob *)argument;
    int total = 0;
    for (size_t index = 0; index < job->count; index++) {
        total += job->values[index];
    }
    job->total = total;
    return NULL;
}

int main(void) {
    int left[] = {1, 2, 3};
    int right[] = {4, 5, 6};
    struct SliceJob jobs[2] = {{left, 3, 0}, {right, 3, 0}};
    pthread_t threads[2];
    for (int index = 0; index < 2; index++) {
        pthread_create(&threads[index], NULL, computePartialSum, &jobs[index]);
    }
    for (int index = 0; index < 2; index++) pthread_join(threads[index], NULL);
    printf("%d\n", jobs[0].total + jobs[1].total);
    return 0;
}
