// Build: cc -fprofile-instr-generate -fcoverage-mapping coverage-instrumentation.c -o test
// Run:   ./test && llvm-profdata merge -o default.profdata default.profraw
// Show:  llvm-cov show ./test -instr-profile=default.profdata
#include <assert.h>
#include <string.h>

static const char *classify(int value) {
    if (value > 0) {
        return "positive"; // Covered: 1 hit
    }
    return "non-positive"; // Uncovered: 0 hits
}

int main(void) {
    assert(strcmp(classify(5), "positive") == 0);
    return 0;
}
