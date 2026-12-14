enum FormulaError {
    DivZero,
}

fn safe_divide(a: i32, b: i32): i32!FormulaError {
    if b == 0 {
        throw FormulaError.DivZero;
    }
    return a / b;
}

fn evaluate(divisor: i32): i32!FormulaError {
    const quotient: i32 = safe_divide(10, divisor)!;
    return quotient + 5;
}

const ok_val: i32!FormulaError = evaluate(5);
const err_val: i32!FormulaError = evaluate(0);
