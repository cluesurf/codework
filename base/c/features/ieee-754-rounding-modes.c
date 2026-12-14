#pragma STDC FENV_ACCESS ON
#include <fenv.h>
#include <stdio.h>

int main(void) {
    volatile double one = 1.0;
    volatile double three = 3.0;
    fesetround(FE_DOWNWARD);
    double down = one / three;
    fesetround(FE_UPWARD);
    double up = one / three;
    fesetround(FE_TONEAREST);
    printf("up>down=%d diff=%e\n", up > down, up - down);
    return 0;
}
