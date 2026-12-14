fn sum_slice(items: &List<i64>): i64 {
    var total: i64 = 0;
    for value in items {
        total = total + value;
    }
    return total;
}

fn main(): i32 {
    var values: List<i64> = [10, 20, 30];
    const before: i64 = sum_slice(&values);
    values.push(40);
    const after: i64 = sum_slice(&values);
    return if before == 60 && after == 100 { 0 } else { 1 };
}
