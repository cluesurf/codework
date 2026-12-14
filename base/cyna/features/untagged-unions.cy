c union FloatBits {
    f: f32;
    bits: u32;
}

fn float_to_bits(value: f32): u32 {
    var raw = FloatBits{ f: value };
    unchecked {
        return raw.bits;
    }
}

fn main(): i32 {
    const bits: u32 = float_to_bits(1.0);
    return if sizeof(FloatBits) == 4 && bits == 0x3F800000 { 0 } else { 1 };
}
