#include <stdio.h>

static const char *eval_op(int opcode) {
    static const void *const table[] = {&&L1, &&L2, &&L3};
    if (opcode < 1 || opcode > 3) return "invalid";
    goto *table[opcode - 1];

L1:
    return "add";
L2:
    return "sub";
L3:
    return "mul";
}

int main(void) {
    printf("%s %s %s\n", eval_op(1), eval_op(2), eval_op(3));
    return 0;
}
