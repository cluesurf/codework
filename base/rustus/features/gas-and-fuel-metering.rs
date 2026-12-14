// On Cardano Plutus V3, the CEK machine deducts execution-unit fuel on every step.
#[rustus::compile]
pub fn spin(n: i64, budget: i64) -> Result<i64, &'static str> {
    let mut remaining = budget;
    let mut acc = 0;
    for step in 0..n {
        if remaining == 0 { return Err("out of gas"); }
        remaining -= 1;
        acc += step;
    }
    Ok(acc)
}

fn main() {
    assert_eq!(spin(5, 500), Ok(10));
    assert_eq!(spin(100_000, 500), Err("out of gas"));
}
