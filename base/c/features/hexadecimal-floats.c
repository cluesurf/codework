#include <stdbool.h>
#include <stdio.h>

int main(void) {
    double exact_half_plus = 0x1.8p-1;
    double sixteen = 0x1.0p4;
    bool matches = exact_half_plus == 0.75;
    printf("%.2f %.1f %s\n", exact_half_plus, sixteen, matches ? "true" : "false");
    return 0;
}
