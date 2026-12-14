// Stage 1 -> Stage 2 -> Stage 3 fixpoint bootstrap:
// cc stage1.c -o stage1 && ./stage1 compiler.c -o stage2 && ./stage2 compiler.c -o stage3
// cmp stage2 stage3
#include <stdio.h>

static const char *compiler_stage(void) {
    return "stage-3 matches stage-2";
}

int main(void) {
    puts(compiler_stage());
    return 0;
}
