#![feature(portable_simd)]
use std::simd::f32x4;

fn main() {
    let a = f32x4::from_array([1.0, 2.0, 3.0, 4.0]);
    let b = f32x4::from_array([5.0, 6.0, 7.0, 8.0]);
    let sum = a + b;
    println!("{:?}", sum.to_array());
}
