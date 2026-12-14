// Verify with: kani -Z function-contracts postconditions.rs
#[kani::requires(value > i32::MIN)]
#[kani::ensures(|result| *result >= 0 && (*result == value || *result == -value))]
fn abs_val(value: i32) -> i32 {
    if value < 0 { -value } else { value }
}

#[kani::proof_for_contract(abs_val)]
fn verify_abs_val_contract() {
    let value: i32 = kani::any();
    let _ = abs_val(value);
}

#[kani::proof]
fn verify_abs_val_examples() {
    assert_eq!(abs_val(-7), 7);
    assert_eq!(abs_val(4), 4);
}
