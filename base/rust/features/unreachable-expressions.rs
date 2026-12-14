fn parity_label(n: i32) -> &'static str {
    match n.abs() % 2 {
        0 => "even",
        1 => "odd",
        _ => unreachable!("remainder mod 2 is always 0 or 1"),
    }
}

fn main() {
    println!("{} {}", parity_label(4), parity_label(7));
}
