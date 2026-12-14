fn halvings(mut value: u32) -> u32 {
    let mut steps: u32 = 0;
    while value > 1 {
        value /= 2;
        steps += 1;
    };
    steps
}

fn main() {
    assert_eq!(halvings(16), 4);
    assert_eq!(halvings(1), 0);
}
