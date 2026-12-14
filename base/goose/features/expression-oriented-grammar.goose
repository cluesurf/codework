fn parityLabel(n: i32) -> u8[:] {
    let label = if n % 2 == 0 { "even" } else { "odd" };
    return label;
}

fn main() {
    print(parityLabel(8), " ", parityLabel(9)); // even odd
}
