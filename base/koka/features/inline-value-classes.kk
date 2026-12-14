pub value struct user-id
  raw : int

pub fun is-admin(id : user-id) : bool
  id.raw == 1

pub fun main()
  val admin = User-id(1)
  // is-admin(1) fails at compile time: expected user-id, got int
  println(is-admin(admin))
