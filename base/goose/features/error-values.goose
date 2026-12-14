enum FormulaVal { Num(i32), Err(u8[:]) }

fn safeDiv(a: i32, b: i32) -> FormulaVal {
    if b == 0 { return FormulaVal.Err("#DIV/0!"); }
    return FormulaVal.Num(a / b);
}

fn addFormula(val: FormulaVal, offset: i32) -> FormulaVal {
    return match val {
        FormulaVal.Num(n) => FormulaVal.Num(n + offset),
        FormulaVal.Err(code) => FormulaVal.Err(code),
    };
}

fn main() {
    let ok = addFormula(safeDiv(10, 5), 5);
    let bad = addFormula(safeDiv(10, 0), 5);
    match ok { FormulaVal.Num(v) => print(v), FormulaVal.Err(e) => print(e) };
    match bad { FormulaVal.Num(v) => print(v), FormulaVal.Err(e) => print(e) };
}
