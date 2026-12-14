var probe_count: i32 = 0;

fn safe_divides(divisor: i32, dividend: i32): bool {
    return divisor != 0 && (dividend % divisor == 0);
}

fn probe_side_effect(): bool {
    probe_count = probe_count + 1;
    return true;
}

fn main(): i32 {
    const divided: bool = safe_divides(0, 10);
    const skipped: bool = true || probe_side_effect();
    return if !divided && skipped && probe_count == 0 { 0 } else { 1 };
}
