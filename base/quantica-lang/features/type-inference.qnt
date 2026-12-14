fn sum_doubled() -> int {
    let numbers = [1, 2, 3];
    let mut doubled = [];
    for n in numbers {
        doubled.push(n * 2);
    }
    let mut total = 0;
    for value in doubled {
        total += value;
    }
    return total;
}

fn main() {
    print(sum_doubled());
}
