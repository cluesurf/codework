#include <cfenv>
#include <iostream>

#pragma STDC FENV_ACCESS ON

int main() {
    volatile double one = 1.0;
    volatile double three = 3.0;
    std::fesetround(FE_DOWNWARD);
    double down = one / three;
    std::fesetround(FE_UPWARD);
    double up = one / three;
    std::fesetround(FE_TONEAREST);
    std::cout << std::boolalpha << (down < up) << " ulp=" << (up - down) << '\n';
}
