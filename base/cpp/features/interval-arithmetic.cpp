#include <algorithm>
#include <cfenv>
#include <iostream>

struct Interval {
    double lo;
    double hi;
};

Interval add(Interval a, Interval b) {
    std::fesetround(FE_DOWNWARD);
    double lo = a.lo + b.lo;
    std::fesetround(FE_UPWARD);
    double hi = a.hi + b.hi;
    std::fesetround(FE_TONEAREST);
    return {lo, hi};
}

int main() {
    Interval a{1.0, 2.0}, b{3.0, 4.0};
    auto sum = add(a, b);
    Interval prod{std::min({a.lo * b.lo, a.lo * b.hi, a.hi * b.lo, a.hi * b.hi}),
                  std::max({a.lo * b.lo, a.lo * b.hi, a.hi * b.lo, a.hi * b.hi})};
    std::cout << '[' << sum.lo << ", " << sum.hi << "] [" << prod.lo << ", " << prod.hi << "]\n";
}
