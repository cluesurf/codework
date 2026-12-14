fn main() {
    let small: i8 = 127;
    let port: u16 = 65535;
    let counter: i64 = 1_000_000_000_000;
    print((small, size_of(i8)));
    print((port, size_of(u16)));
    print((counter, size_of(i64)));
}
