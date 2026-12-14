let mut probe_count: int = 0;

fn safe_divides(divisor: int, dividend: int) -> bool {
    return divisor != 0 && (dividend % divisor == 0);
}

fn probe_side_effect() -> bool {
    probe_count += 1;
    return true;
}

fn main() {
    let divisible = safe_divides(0, 10);
    let skipped = true || probe_side_effect();
    print(divisible);
    print(skipped);
    print(probe_count);
}
