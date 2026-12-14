fn safe_divides(divisor: int, dividend: int) -> bool {
    return divisor != 0 && (dividend % divisor == 0);
}

fn probe_side_effect(count: &mut int) -> bool {
    *count = *count + 1;
    return true;
}

fn check_short_circuit() -> (bool, bool, int) {
    let mut probe_count = 0;
    let divided = safe_divides(0, 10);
    let skipped = true || probe_side_effect(&mut probe_count);
    return (divided, skipped, probe_count);
}
