// Rustus validators compiled to Plutus V3 UPLC are pure by construction:
// console I/O and global mutation fail compilation during SIR lowering.
#[rustus::compile]
pub fn square_sum(a: i64, b: i64) -> i64 {
    a * a + b * b
}

fn main() {
    assert_eq!(square_sum(3, 4), 25);
}
