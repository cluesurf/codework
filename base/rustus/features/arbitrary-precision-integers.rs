use num_bigint::BigInt;

fn factorial(n: u32) -> BigInt {
    (1..=n).fold(BigInt::from(1u32), |acc, k| acc * k)
}

fn main() {
    let pow100 = BigInt::from(2u32).pow(100);
    assert_eq!(pow100.to_string(), "1267650600228229401496703205376");
    assert_eq!(factorial(30).to_string(), "265252859812191058636308480000000");
}
