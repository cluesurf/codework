fn add_pair<T>(left: T, right: T): T {
    return left + right;
}

fn main(): i32 {
    const int_sum: i32 = add_pair<i32>(5, 6);
    const float_sum: f64 = add_pair<f64>(1.5, 3.0);
    const distinct_sizes: bool = sizeof(i32) == 4 && sizeof(f64) == 8;
    return if int_sum == 11 && float_sum == 4.5 && distinct_sizes { 0 } else { 1 };
}
