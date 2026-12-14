use std::mem::size_of;
use std::num::NonZeroU64;

fn main() {
    assert_eq!(size_of::<NonZeroU64>(), 8);
    assert_eq!(size_of::<Option<NonZeroU64>>(), 8);
}
