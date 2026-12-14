use std::mem::size_of;

#[repr(C)]
union FloatBits {
    float_value: f32,
    bits: u32,
}

fn main() {
    let overlay = FloatBits { float_value: 1.0 };
    let bit_pattern = unsafe { overlay.bits };
    assert_eq!(size_of::<FloatBits>(), 4);
    assert_eq!(bit_pattern, 0x3F80_0000);
    println!("0x{bit_pattern:08X} size={}", size_of::<FloatBits>());
}
