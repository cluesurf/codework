fn safe_divides(divisor: i32, dividend: i32) -> bool {
    divisor != 0 && !(dividend == i32::MIN && divisor == -1) && (dividend % divisor == 0)
}

fn probe_side_effect(probe_count: &mut i32) -> bool {
    *probe_count += 1;
    true
}

#[kani::proof]
fn verify_short_circuit_logic() {
    assert!(!safe_divides(0, 10));
    let mut probe_count = 0;
    let result = true || probe_side_effect(&mut probe_count);
    assert!(result);
    assert_eq!(probe_count, 0);

    let divisor: i32 = kani::any();
    let dividend: i32 = kani::any();
    let _ = safe_divides(divisor, dividend);
}
