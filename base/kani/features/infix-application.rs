// Rust uses built-in infix operators (`%`, `==`) and extension-trait method
// syntax (`a.divides(b)`) to place a named predicate between two operands.
fn divides(divisor: i32, dividend: i32) -> bool {
    divisor != 0 && dividend % divisor == 0
}

trait Divides {
    fn divides(self, dividend: i32) -> bool;
}

impl Divides for i32 {
    fn divides(self, dividend: i32) -> bool {
        divides(self, dividend)
    }
}

#[kani::proof]
fn verify_divides() {
    assert!(3.divides(12));
    assert!(!5.divides(12));
    let factor: i32 = kani::any();
    kani::assume((1..=100).contains(&factor));
    assert!(factor.divides(factor * 4));
}
