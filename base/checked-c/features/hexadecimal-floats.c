#include <stdchecked.h>
#include <stdio.h>

int main(void) {
    double exact_half_plus = 0x1.8p-1;
    int matches = (exact_half_plus == 0.75);
    printf("%.2f matches=%d\n", exact_half_plus, matches);
    return 0;
}
