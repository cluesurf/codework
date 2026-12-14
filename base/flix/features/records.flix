type alias Book = { title = String, pages = Int32 }

def summarizeBook(book: Book): String =
    "${book#title} (${book#pages} pages)"

def main(): Unit \ IO =
    let sicp = { title = "SICP", pages = 657 };
    println(summarizeBook(sicp))
