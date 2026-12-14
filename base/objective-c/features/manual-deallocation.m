#import <Foundation/Foundation.h>
#include <stdlib.h>

int main(void) {
    @autoreleasepool {
        int *numbers = (int *)malloc(4 * sizeof(int));
        if (numbers == NULL) {
            return 1;
        }
        numbers[0] = 5;
        numbers[1] = 10;
        numbers[2] = 15;
        numbers[3] = 20;
        int sum = 0;
        for (int index = 0; index < 4; index++) {
            sum += numbers[index];
        }
        free(numbers);
        numbers = NULL;
        printf("sum=%d cleared=%s\n", sum, numbers == NULL ? "YES" : "NO");
    }
    return 0;
}
