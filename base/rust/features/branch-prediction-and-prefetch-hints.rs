#![feature(core_intrinsics)]
use std::intrinsics::{likely, prefetch_read_data};

fn sum_non_zero(items: &[i32]) -> i32 {
    let mut total = 0;
    for (i, &item) in items.iter().enumerate() {
        if i + 8 < items.len() {
            unsafe { prefetch_read_data(items.as_ptr().add(i + 8), 3); }
        }
        if likely(item != 0) {
            total += item;
        }
    }
    total
}

fn main() {
    println!("{}", sum_non_zero(&[3, 0, 5, 2, 0, 10]));
}
