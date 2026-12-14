object EmailSplit:
  def unapply(text: String): Option[(String, String)] =
    text.split("@") match
      case Array(user, domain) => Some((user, domain))
      case _ => None

def describe(input: String): String = input match
  case EmailSplit(user, domain) => s"$user at $domain"
  case _ => "not an email"

@main def run(): Unit =
  println(describe("ada@clue.surf"))
  println(describe("invalid"))
