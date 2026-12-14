#include <stdio.h>
#include <stdlib.h>

int main(void) {
    const char *value = "42";
    int parsed = atoi(value);
    {
        int value = parsed;
        int doubled = value * 2;
        {
            int value = doubled;
            printf("%d\n", value);
        }
    }
    return 0;
}
