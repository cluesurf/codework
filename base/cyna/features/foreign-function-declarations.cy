extern {
    c("abs") fn c_abs(value: c_int): c_int;
}

fn main(): i32 {
    const a: c_int = c_abs(-42);
    const b: c_int = c_abs(17);
    return if a == 42 && b == 17 { 0 } else { 1 };
}
