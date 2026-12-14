pub fn add_wrapping(a: u32, b: u32) -> u32 {
    a.wrapping_add(b)
}

pub fn add_unary_bounded(a: u8, b: u8) -> u16 {
    let mut remaining = a;
    let mut total = b as u16;
    while remaining > 0 {
        total += 1;
        remaining -= 1;
    }
    total
}
