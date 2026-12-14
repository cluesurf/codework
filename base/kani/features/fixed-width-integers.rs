use std::mem::size_of_val;

#[kani::proof]
fn verify_fixed_width_integers() {
    let small: i8 = 127;
    let port: u16 = 65535;
    let counter: i64 = 1_000_000_000_000;

    assert_eq!(size_of_val(&small), 1);
    assert_eq!(size_of_val(&port), 2);
    assert_eq!(size_of_val(&counter), 8);
    assert_eq!(small, i8::MAX);
    assert_eq!(port, u16::MAX);
}
