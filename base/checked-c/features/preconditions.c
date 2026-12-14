#include <stdchecked.h>
#include <stdio.h>

int safe_div(int a, int b) _Where b != 0 _Checked {
    return a / b;
}

int main(void) {
    int a = 42, b = 6;
    if (b != 0) {
        printf("%d\n", safe_div(a, b));
    }
    return 0;
}
