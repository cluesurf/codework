// Verify with: kani -Z function-contracts preconditions.rs
#[kani::requires(divisor != 0 && !(dividend == i32::MIN && divisor == -1))]
fn safe_div(dividend: i32, divisor: i32) -> i32 {
    dividend / divisor
}

#[kani::proof_for_contract(safe_div)]
fn verify_safe_div_contract() {
    let dividend: i32 = kani::any();
    let divisor: i32 = kani::any();
    let _ = safe_div(dividend, divisor);
}

#[kani::proof]
#[kani::stub_verified(safe_div)]
fn verify_guarded_caller() {
    let dividend: i32 = kani::any();
    let divisor: i32 = kani::any();
    if divisor != 0 && !(dividend == i32::MIN && divisor == -1) {
        let _ = safe_div(dividend, divisor);
    }
    assert_eq!(safe_div(10, 2), 5);
    // An unguarded call `safe_div(10, 0)` fails Kani's precondition check.
}
