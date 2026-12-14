fn safe_divides(divisor: i64, dividend: i64) -> bool {
    divisor != 0 && (dividend % divisor == 0)
}

fn probe_side_effect(probe_count: &mut i64) -> bool {
    *probe_count += 1;
    true
}

fn main() {
    let mut probe_count = 0;
    assert!(!safe_divides(0, 10));
    let skipped = true || probe_side_effect(&mut probe_count);
    assert!(skipped && probe_count == 0);
}
