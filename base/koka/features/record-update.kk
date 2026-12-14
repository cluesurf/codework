pub struct profile
  name : string
  role : string
  active : bool

pub fun main()
  val original = Profile("Ada", "member", True)
  val promoted = original(role = "admin")
  println(promoted.name ++ ":" ++ promoted.role ++ ":" ++ promoted.active.show)
  println("original=" ++ original.role)
