const base: i32 = 10;

fn addBase(x: i32) -> i32 {
    return x + base;
}

fn caller() -> i32 {
    let base: i32 = 100;
    _ = base;
    return addBase(5);
}
