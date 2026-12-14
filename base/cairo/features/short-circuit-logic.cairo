fn safe_divides(divisor: u32, dividend: u32) -> bool {
    divisor != 0 && (dividend % divisor == 0)
}

fn probe_side_effect(ref probe_count: u32) -> bool {
    probe_count += 1;
    true
}

fn main() {
    assert_eq!(safe_divides(0, 10), false);
    assert_eq!(safe_divides(5, 10), true);

    let mut probe_count: u32 = 0;
    let outcome = true || probe_side_effect(ref probe_count);
    assert_eq!(outcome, true);
    assert_eq!(probe_count, 0);
}
