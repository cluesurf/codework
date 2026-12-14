const MAX_RETRIES: u32 = 3;

fn total_attempts(extra: u32) -> u32 {
    MAX_RETRIES + extra
}

#[kani::proof]
fn verify_constant_declarations() {
    assert_eq!(total_attempts(2), 5);
    let extra: u32 = kani::any();
    kani::assume(extra <= 1_000);
    assert_eq!(total_attempts(extra), 3 + extra);
}
