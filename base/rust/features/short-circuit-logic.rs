fn safe_divides(divisor: i32, dividend: i32) -> bool {
    divisor != 0 && (dividend % divisor == 0)
}

fn probe_side_effect(probe_count: &mut usize) -> bool {
    *probe_count += 1;
    true
}

fn main() {
    let mut probe_count = 0;
    let divides = safe_divides(0, 10);
    let short_circuited = true || probe_side_effect(&mut probe_count);
    assert!(!divides);
    assert!(short_circuited);
    assert_eq!(probe_count, 0);
    println!("divides={divides} short_circuited={short_circuited} probes={probe_count}");
}
