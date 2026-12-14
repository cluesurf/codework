use prusti_contracts::*;

#[pure]
#[requires(!(dividend == i32::MIN && divisor == -1))]
fn safe_divides(divisor: i32, dividend: i32) -> bool {
    divisor != 0 && (dividend % divisor == 0)
}

fn probe_side_effect(probe_count: &mut i32) -> bool {
    *probe_count += 1;
    true
}

fn main() {
    assert!(!safe_divides(0, 10));
    let mut probe_count = 0;
    let outcome = true || probe_side_effect(&mut probe_count);
    assert!(outcome);
    assert_eq!(probe_count, 0);
}
