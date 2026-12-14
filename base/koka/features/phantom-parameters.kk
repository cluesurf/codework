pub type user-tag
pub type order-tag

pub value struct tagged-id<t>
  value : int

pub fun find-user(id : tagged-id<user-tag>) : string
  "user#" ++ id.value.show

pub fun main()
  val uid : tagged-id<user-tag> = Tagged-id(7)
  val oid : tagged-id<order-tag> = Tagged-id(7)
  // find-user(oid) fails at compile time: expected tagged-id<user-tag>
  println(find-user(uid))
  println(oid.value)
