use std::marker::PhantomData;
use std::mem::size_of;
use vstd::prelude::*;

verus! {

pub struct UserTag;
pub struct OrderTag;

pub struct TaggedId<Tag> {
    pub value: u64,
    pub marker: PhantomData<Tag>,
}

impl<Tag> TaggedId<Tag> {
    pub fn new(value: u64) -> (id: Self)
        ensures
            id.value == value,
    {
        TaggedId { value, marker: PhantomData }
    }
}

} // verus!

pub fn find_user(id: TaggedId<UserTag>) -> String {
    format!("user#{}", id.value)
}

fn main() {
    let user_id: TaggedId<UserTag> = TaggedId::new(7);
    let _order_id: TaggedId<OrderTag> = TaggedId::new(7);
    assert_eq!(size_of::<TaggedId<UserTag>>(), size_of::<u64>());
    assert_eq!(find_user(user_id), "user#7");
    // Passing `_order_id` to `find_user` fails compilation (mismatched `Tag`).
}
