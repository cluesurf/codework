#[kani::proof]
fn verify_radix_literals() {
    let binary = 0b101010;
    let octal = 0o52;
    let hexadecimal = 0x2A;

    assert_eq!(binary, 42);
    assert_eq!(octal, 42);
    assert_eq!(hexadecimal, 42);
    assert!(binary == octal && octal == hexadecimal);
}
