fn main() {
    let left = 3_i32 << 2;
    let arith_right = -16_i32 >> 2;
    let logical_right = ((-16_i32) as u32) >> 2;
    println!("{left} {arith_right} {logical_right}");
}
