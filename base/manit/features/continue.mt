fn sum_positives() -> int {
    let items = [3, -1, 4, -2, 5];
    let mut total = 0;
    for item in items {
        if item < 0 {
            continue;
        }
        total = total + item;
    }
    return total;
}
