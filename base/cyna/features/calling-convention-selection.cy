export c("add_integers") fn add_integers(left: i32, right: i32): i32 {
    return left + right;
}

fn apply_c_callback(callback: c fn(i32, i32): i32, a: i32, b: i32): i32 {
    return callback(a, b);
}

fn main(): i32 {
    return if apply_c_callback(add_integers, 19, 23) == 42 { 0 } else { 1 };
}
