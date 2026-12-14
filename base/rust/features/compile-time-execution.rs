const fn factorial(number: u64) -> u64 {
    let mut result = 1;
    let mut current = 2;
    while current <= number {
        result *= current;
        current += 1;
    }
    result
}

const FACT_6: u64 = factorial(6);

fn main() {
    assert_eq!(FACT_6, 720);
    println!("{FACT_6}");
}
