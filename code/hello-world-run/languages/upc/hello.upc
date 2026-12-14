#include <upc.h>
#include <stdio.h>

int main() {
    if (MYTHREAD == 0) {
        printf("Hello, World!\n");
    }
    return 0;
}
