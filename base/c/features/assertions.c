#include <assert.h>
#include <stdio.h>

static int positive_ratio(int numerator, int denominator) {
    assert(denominator > 0);
    return numerator / denominator;
}

int main(void) {
    printf("%d\n", positive_ratio(10, 2));
    return 0;
}
