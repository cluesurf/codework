// Build across units with LTO: cc -O2 -flto math_unit.c main_unit.c -o app
#include <stdio.h>

extern int double_val(int x);

int double_val(int x) {
    return x * 2;
}

int main(void) {
    printf("%d\n", double_val(21));
    return 0;
}
