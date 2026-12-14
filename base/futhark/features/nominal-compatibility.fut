module type ENTITY_ID = {
  type t
  val make : i64 -> t
  val unwrap : t -> i64
}

module Account : ENTITY_ID = {
  type t = {id: i64}
  def make (id: i64) : t = {id}
  def unwrap (a: t) : i64 = a.id
}

module Customer : ENTITY_ID = {
  type t = {id: i64}
  def make (id: i64) : t = {id}
  def unwrap (c: t) : i64 = c.id
}

def close_account (account: Account.t) : i64 =
  Account.unwrap account

entry main : i64 =
  -- Passing `Customer.make 1` to `close_account` is a compile-time type error.
  close_account (Account.make 1)
