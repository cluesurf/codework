use std::mem::size_of;
use std::num::NonZeroU64;
use vstd::prelude::*;

verus! {

pub proof fn lemma_option_niche_invariant(value: Option<u64>)
    ensures
        value.is_some() <==> match value {
            Some(_) => true,
            None => false,
        },
{
}

} // verus!

fn main() {
    assert_eq!(size_of::<NonZeroU64>(), 8);
    assert_eq!(size_of::<Option<NonZeroU64>>(), 8);
    let some_id = NonZeroU64::new(42);
    assert_eq!(some_id.map(NonZeroU64::get), Some(42));
}
