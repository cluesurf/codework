open class TokenIssuer:
  final def algorithm(): String = "SHA-256"
  def label(): String = "default"

class CustomIssuer extends TokenIssuer:
  override def label(): String = "custom"
  // Compile error: method algorithm cannot override final member
  // override def algorithm(): String = "MD5"

@main def run(): Unit =
  val issuer = CustomIssuer()
  println(s"${issuer.label()}: ${issuer.algorithm()}")
