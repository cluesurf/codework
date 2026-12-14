// Step 1: cc -O2 -fprofile-instr-generate profile-guided-optimization.c -o app && ./app
// Step 2: llvm-profdata merge -output=default.profdata default.profraw
// Step 3: cc -O2 -fprofile-instr-use=default.profdata profile-guided-optimization.c -o app
#include <stdio.h>

static const char *classify(int value) {
    if (value > 0) {
        return "fast";
    }
    return "slow";
}

int main(void) {
    int fast_hits = 0;
    for (int index = 0; index < 1000; index++) {
        const char *label = classify(index < 990 ? 1 : 0);
        if (label[0] == 'f') fast_hits++;
    }
    printf("%s (%d/1000)\n", classify(1), fast_hits);
    return 0;
}
