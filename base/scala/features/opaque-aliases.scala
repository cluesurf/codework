object Auth:
  opaque type Token = String
  def issueToken(raw: String): Token = raw
  def tokenPrefix(token: Token): String = token.take(3)

@main def run(): Unit =
  val token = Auth.issueToken("abc123")
  println(Auth.tokenPrefix(token))
  // Compile-time error outside Auth: Auth.tokenPrefix("abc123")
