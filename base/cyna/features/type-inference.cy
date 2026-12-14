fn doubled_sum(): i64 {
    const numbers = [1, 2, 3];
    var total = 0;
    for item in numbers {
        const doubled = item * 2;
        total = total + doubled;
    }
    return total;
}

fn main(): i32 {
    return if doubled_sum() == 12 { 0 } else { 1 };
}
