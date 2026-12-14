import gleam/int

pub type UserTag

pub type OrderTag

pub type TaggedId(tag) {
  TaggedId(value: Int)
}

pub fn find_user(id: TaggedId(UserTag)) -> String {
  "user#" <> int.to_string(id.value)
}

pub fn demo() -> String {
  let user_id: TaggedId(UserTag) = TaggedId(7)
  let _order_id: TaggedId(OrderTag) = TaggedId(7)
  // Calling find_user(_order_id) fails at compile time with zero runtime overhead.
  find_user(user_id)
}
