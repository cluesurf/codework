use std::mem;

fn byte_sizes() -> (int, int, int) {
    let small: i8 = 127;
    let port: u16 = 65535;
    let counter: i64 = 1000000000000;
    return (mem::size_of(small), mem::size_of(port), mem::size_of(counter));
}
