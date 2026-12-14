use std::mem::size_of_val;

fn main() {
    let small: i8 = 127;
    let port: u16 = 65_535;
    let counter: i64 = 1_000_000_000_000;
    assert_eq!(size_of_val(&small), 1);
    assert_eq!(size_of_val(&port), 2);
    assert_eq!(size_of_val(&counter), 8);
    assert_eq!(i8::MAX, 127);
    assert_eq!(u16::MAX, 65_535);
}
