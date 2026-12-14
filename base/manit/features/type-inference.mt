fn sum_doubled() -> int {
    let numbers = [1, 2, 3];
    let mut total = 0;
    for value in numbers {
        total = total + value * 2;
    }
    return total;
}
