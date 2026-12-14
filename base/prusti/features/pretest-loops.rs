use prusti_contracts::*;

#[requires(n >= 1)]
fn halvings(mut n: u32) -> u32 {
    let mut steps = 0;
    while n > 1 {
        body_invariant!(n >= 1);
        n /= 2;
        steps += 1;
    }
    steps
}

fn main() {
    assert_eq!(halvings(16), 4);
    assert_eq!(halvings(1), 0);
}
