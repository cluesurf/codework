use std::marker::PhantomData;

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
    let user_id: TaggedId<UserTag> = TaggedId { value: 7, _tag: PhantomData };
    let _order_id: TaggedId<OrderTag> = TaggedId { value: 7, _tag: PhantomData };
    // find_user(_order_id) fails at compile time: expected TaggedId<UserTag>.
    println!("{}", find_user(user_id));
}
