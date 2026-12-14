use std::mem::size_of_val;
use vstd::prelude::*;

verus! {

pub proof fn lemma_suffixed_bounds() {
    let small = 255u8;
    let wide = 1000i64;
    assert(small == u8::MAX);
    assert(wide == 1000);
}

} // verus!

fn main() {
    let small = 255u8;
    let wide = 1000i64;
    let ratio = 0.5f32;
    assert_eq!(size_of_val(&small), 1);
    assert_eq!(size_of_val(&wide), 8);
    assert_eq!(size_of_val(&ratio), 4);
}
