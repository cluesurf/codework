#include <stdio.h>

typedef enum { CALC_OK = 0, CALC_DIV_ZERO = 1 } CalcError;
typedef struct { CalcError error; int value; } CalcValue;

static CalcValue divide_value(int numerator, int divisor) {
    if (divisor == 0) return (CalcValue){CALC_DIV_ZERO, 0};
    return (CalcValue){CALC_OK, numerator / divisor};
}

static CalcValue add_value(CalcValue left, int right) {
    if (left.error != CALC_OK) return left;
    return (CalcValue){CALC_OK, left.value + right};
}

static void print_value(CalcValue result) {
    if (result.error == CALC_DIV_ZERO) puts("#DIV/0!");
    else printf("%d\n", result.value);
}

int main(void) {
    print_value(add_value(divide_value(10, 5), 5));
    print_value(add_value(divide_value(10, 0), 5));
    return 0;
}
