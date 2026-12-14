#include <stdchecked.h>
#include <stdio.h>

static const int base = 10;

int add_base(int x) _Checked {
    return x + base;
}

int caller(void) _Checked {
    int base = 100;
    (void)base;
    return add_base(5);
}

int main(void) {
    printf("%d\n", caller());
    return 0;
}
