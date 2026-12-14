fn main() {
    let small: i8 = 127;
    let port: u16 = 65535;
    let counter: i64 = 1000000000000;
    print(small, " bytes=", sizeof(i8));
    print(port, " bytes=", sizeof(u16));
    print(counter, " bytes=", sizeof(i64));
}
