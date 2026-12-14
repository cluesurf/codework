fn sum_doubled() -> i64 {
    let numbers = [1, 2, 3];
    let mut total = 0;
    for value in numbers {
        total += value * 2;
    }
    total
}

fn main() {
    assert_eq!(sum_doubled(), 12);
}
