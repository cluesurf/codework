case class Profile(name: String, role: String, active: Boolean)

@main def run(): Unit =
  val original = Profile(name = "Ada", role = "member", active = true)
  val promoted = original.copy(role = "admin")
  println(promoted)
  println(original.role)
