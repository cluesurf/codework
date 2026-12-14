use std::marker::PhantomData;
use std::mem::size_of;

struct UserTag;
struct OrderTag;

struct TaggedId<Tag> {
    value: u32,
    _tag: PhantomData<Tag>,
}

fn find_user(identifier: TaggedId<UserTag>) -> String {
    format!("user#{}", identifier.value)
}

#[kani::proof]
fn verify_phantom_parameters() {
    let user_id: TaggedId<UserTag> = TaggedId { value: 7, _tag: PhantomData };
    let _order_id: TaggedId<OrderTag> = TaggedId { value: 7, _tag: PhantomData };
    // find_user(_order_id) fails at compile time (expected TaggedId<UserTag>).
    assert_eq!(size_of::<TaggedId<UserTag>>(), size_of::<u32>());
    assert_eq!(find_user(user_id), "user#7");
}
