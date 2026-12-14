fn sum_positives(): i32 {
    const items: [5]i32 = [3, -1, 4, -2, 5];
    var total: i32 = 0;
    for item in items {
        if item < 0 {
            continue;
        }
        total = total + item;
    }
    return total;
}

fn main(): i32 {
    return if sum_positives() == 12 { 0 } else { 1 };
}
