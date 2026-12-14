use std::mem::size_of_val;

fn main() {
    let small = 255u8;
    let wide = 1000i64;
    let ratio = 0.5f32;
    println!("{} {} {}", size_of_val(&small), size_of_val(&wide), size_of_val(&ratio));
}
