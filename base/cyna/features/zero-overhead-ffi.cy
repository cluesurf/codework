extern {
    c("hypot") fn c_hypot(x: f64, y: f64): f64;
}

fn main(): i32 {
    const distance: f64 = c_hypot(3.0, 4.0);
    return if distance == 5.0 { 0 } else { 1 };
}
