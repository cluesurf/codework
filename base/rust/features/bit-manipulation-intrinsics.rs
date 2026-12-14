fn inspect_bits(value: u32) -> (u32, u32, u32) {
    (value.count_ones(), value.leading_zeros(), value.rotate_left(4))
}

fn main() {
    let (popcount, leading_zeros, rotated) = inspect_bits(0x0000_00F5);
    println!("pop={popcount} clz={leading_zeros} rot=0x{rotated:08X}");
}
