case class Book(title: String, pages: Int)

def summarize(book: Book): String =
  s"${book.title} (${book.pages} pages)"

@main def run(): Unit =
  val book = Book(title = "SICP", pages = 657)
  println(summarize(book))
