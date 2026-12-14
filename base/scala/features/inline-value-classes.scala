class UserId(val raw: Int) extends AnyVal

def isAdmin(id: UserId): Boolean = id.raw == 1

@main def run(): Unit =
  println(isAdmin(new UserId(1)))
  // Compile-time type mismatch: isAdmin(1)
