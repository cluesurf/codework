#include <stdbool.h>
#include <stdio.h>

int main(void) {
    unsigned _BitInt(5) first = 12;
    unsigned _BitInt(5) second = 7;
    unsigned _BitInt(5) sum = first + second;

    _BitInt(12) left = 1000;
    _BitInt(12) right = 1000;
    _BitInt(12) signed_sum = left + right;

    unsigned _BitInt(5) maximum = 31;
    unsigned _BitInt(5) one = 1;
    unsigned _BitInt(5) wrapped = maximum + one;
    bool overflowed = (wrapped < maximum);

    printf("u5=%u i12=%d wrap=%u overflow=%s\n",
           (unsigned int)sum, (int)signed_sum,
           (unsigned int)wrapped, overflowed ? "true" : "false");
    return 0;
}
