fn parity(n: i32) -> &'static str {
    let label = if n % 2 == 0 { "even" } else { "odd" };
    label
}

fn main() {
    println!("{} {}", parity(4), parity(7));
}
