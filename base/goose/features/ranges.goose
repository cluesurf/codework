fn sumEvenRange() -> i32 {
    var total = 0;
    for n in 2..11 {
        if n % 2 == 0 {
            total = total + n;
        }
    }
    return total;
}

fn main() {
    print(sumEvenRange()); // 30
}
