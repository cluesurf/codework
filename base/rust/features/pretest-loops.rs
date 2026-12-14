fn halvings(mut number: u32) -> u32 {
    let mut steps = 0;
    while number > 1 {
        number /= 2;
        steps += 1;
    }
    steps
}

fn main() {
    assert_eq!(halvings(16), 4);
    assert_eq!(halvings(1), 0);
    println!("{} {}", halvings(16), halvings(1));
}
