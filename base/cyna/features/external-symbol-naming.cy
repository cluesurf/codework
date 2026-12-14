export c("math_sum_v1") fn compute_total(a: i32, b: i32): i32 {
    return a + b;
}

fn main(): i32 {
    return if compute_total(11, 9) == 20 { 0 } else { 1 };
}
