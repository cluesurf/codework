fn sum_even_range(start: int, stop: int, step: int) -> int {
    let mut total: int = 0;
    for value in (start..=stop).step_by(step) {
        total += value;
    }
    return total;
}

fn main() {
    print(sum_even_range(2, 10, 2));
}
