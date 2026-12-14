#import "Basic";

Formula_Error :: enum {
    NONE;
    DIV_BY_ZERO;
}

safe_divide :: (left: int, right: int) -> int, Formula_Error {
    if right == 0 return 0, .DIV_BY_ZERO;
    return left / right, .NONE;
}

eval_formula :: (divisor: int) -> int, Formula_Error {
    quotient, status := safe_divide(10, divisor);
    if status != .NONE return 0, status;
    return quotient + 5, .NONE;
}

main :: () {
    value_ok, status_ok := eval_formula(5);
    value_bad, status_bad := eval_formula(0);
    print("(%, %) (%, %)\n", value_ok, status_ok, value_bad, status_bad);
}
