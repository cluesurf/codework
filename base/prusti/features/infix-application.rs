use prusti_contracts::*;

#[pure]
#[requires(a != 0 && !(b == i32::MIN && a == -1))]
#[ensures(result == (b % a == 0))]
fn divides(a: i32, b: i32) -> bool {
    b % a == 0
}

trait InfixDivides {
    fn divides(self, target: Self) -> bool;
}

impl InfixDivides for i32 {
    fn divides(self, target: Self) -> bool {
        divides(self, target)
    }
}

fn main() {
    // Rust applies built-in operators (`%`, `==`) infix and places named
    // binary operations between operands through trait receiver calls.
    assert!(3.divides(12));
    assert!(!5.divides(12));
}
