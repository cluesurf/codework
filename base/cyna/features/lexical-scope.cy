const base: i32 = 10;

fn add_base(x: i32): i32 {
    return x + base;
}

fn caller(): i32 {
    const base: i32 = 100;
    return add_base(5);
}

fn main(): i32 {
    return if caller() == 15 { 0 } else { 1 };
}
