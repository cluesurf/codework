// Computes twice the supplied integer value.
fn double_value(n: i64): i64 {
    return 2 * n; // Multiply the input by 2
}

fn main(): i32 {
    return if double_value(21) == 42 { 0 } else { 1 };
}
