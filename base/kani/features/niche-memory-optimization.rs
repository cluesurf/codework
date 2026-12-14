use std::mem::size_of;
use std::num::NonZeroU64;

#[kani::proof]
fn verify_niche_memory_optimization() {
    const { assert!(size_of::<NonZeroU64>() == 8) }
    const { assert!(size_of::<Option<NonZeroU64>>() == 8) }
    assert_eq!(size_of::<NonZeroU64>(), size_of::<Option<NonZeroU64>>());

    let some_value = NonZeroU64::new(42);
    let none_value = NonZeroU64::new(0);
    assert!(some_value.is_some());
    assert!(none_value.is_none());
}
