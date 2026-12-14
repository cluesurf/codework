// Sierra specializes `add_pair` separately for each concrete integer width with zero boxing.
fn add_pair<T, +Add<T>, +Drop<T>>(left: T, right: T) -> T {
    left + right
}

fn main() {
    let int_sum = add_pair::<i32>(4_i32, 7_i32);
    // 64-bit specialization using fixed-point tenths (15 = 1.5, 30 = 3.0 -> 45 = 4.5).
    let wide_sum = add_pair::<i64>(15_i64, 30_i64);

    assert_eq!(int_sum, 11_i32);
    assert_eq!(wide_sum, 45_i64);
}
