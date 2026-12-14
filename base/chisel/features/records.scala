import chisel3._

case class Book(title: String, pages: Int) {
  def summary: String = s"$title ($pages pages)"
}

val sicp = Book(title = "SICP", pages = 657)
val text: String = sicp.summary
