use std::marker::PhantomData;
use std::mem::size_of;

struct UserTag;
struct OrderTag;

struct TaggedId<Tag> {
    value: u64,
    _tag: PhantomData<Tag>,
}

fn find_user(id: TaggedId<UserTag>) -> String {
    format!("user#{}", id.value)
}

fn main() {
    let user_id = TaggedId::<UserTag> { value: 7, _tag: PhantomData };
    let _order_id = TaggedId::<OrderTag> { value: 7, _tag: PhantomData };
    // Passing `_order_id` to `find_user` fails at compile time.
    assert_eq!(size_of::<TaggedId<UserTag>>(), size_of::<u64>());
    assert_eq!(find_user(user_id), "user#7");
}
