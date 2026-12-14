#import <Foundation/Foundation.h>
#include <pthread.h>

typedef struct {
    const int *values;
    size_t count;
    int partialSum;
} SumTask;

static void *computePartialSum(void *argument) {
    SumTask *task = (SumTask *)argument;
    int total = 0;
    for (size_t index = 0; index < task->count; index++) {
        total += task->values[index];
    }
    task->partialSum = total;
    return NULL;
}

int main(void) {
    @autoreleasepool {
        int leftValues[3] = {1, 2, 3};
        int rightValues[3] = {4, 5, 6};
        SumTask leftTask = { leftValues, 3, 0 };
        SumTask rightTask = { rightValues, 3, 0 };
        pthread_t firstThread, secondThread;
        pthread_create(&firstThread, NULL, computePartialSum, &leftTask);
        pthread_create(&secondThread, NULL, computePartialSum, &rightTask);
        pthread_join(firstThread, NULL);
        pthread_join(secondThread, NULL);
        printf("%d\n", leftTask.partialSum + rightTask.partialSum);
    }
    return 0;
}
