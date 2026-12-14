use core::num::traits::Bounded;

fn main() {
    let small: i8 = 127_i8;
    let port: u16 = 65535_u16;
    let counter: i64 = 1_000_000_000_000_i64;

    // Guaranteed fixed widths: i8 = 1 byte, u16 = 2 bytes, i64 = 8 bytes.
    assert_eq!(small, Bounded::<i8>::MAX);
    assert_eq!(port, Bounded::<u16>::MAX);
    assert_eq!(counter, 1_000_000_000_000_i64);
}
