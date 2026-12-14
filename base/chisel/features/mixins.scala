import chisel3._

trait Timestamped {
  def tag(text: String): String = s"[2026] $text"
}

class Note extends Timestamped
class Alert extends Timestamped

val noteTag: String = (new Note).tag("hello")
val alertTag: String = (new Alert).tag("disk")
