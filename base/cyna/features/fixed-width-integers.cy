fn main(): i32 {
    const small: i8 = 127;
    const port: u16 = 65535;
    const counter: i64 = 1_000_000_000_000;
    const sizes: (usize, usize, usize) = (sizeof(i8), sizeof(u16), sizeof(i64));
    const ok: bool = small == 127 && port == 65535 && counter == 1_000_000_000_000;
    return if ok && sizes.0 == 1 && sizes.1 == 2 && sizes.2 == 8 { 0 } else { 1 };
}
