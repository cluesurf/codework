trait Timestamped:
  def tag(text: String): String = s"[2026] $text"

class Note extends Timestamped
class Alert extends Timestamped

@main def run(): Unit =
  println(Note().tag("hello"))
  println(Alert().tag("disk"))
