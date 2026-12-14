use std::mem::size_of_val;

fn main() {
    let small = 255u8;
    let wide = 1000i64;
    let ratio = 0.5f32;
    assert_eq!(size_of_val(&small), 1);
    assert_eq!(size_of_val(&wide), 8);
    assert_eq!(size_of_val(&ratio), 4);
}
