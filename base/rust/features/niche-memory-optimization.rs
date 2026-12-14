use std::mem::size_of;
use std::num::NonZeroU64;

fn main() {
    let raw_size = size_of::<NonZeroU64>();
    let opt_size = size_of::<Option<NonZeroU64>>();
    println!("NonZeroU64={raw_size} Option<NonZeroU64>={opt_size}");
}
