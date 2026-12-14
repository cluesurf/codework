struct Book {
    title: str
    pages: int
}

SummarizeBook(a: &Arena, book: Book): OutOfMemory!str from a {
    return try a.Fmt("{title} ({pages} pages)", (title: book.title, pages: book.pages))
}

export Main(sys: &System): OutOfMemory|WriteError!void {
    book := Book(title: "SICP", pages: 657)
    summary := try SummarizeBook(sys.arena, book)
    try sys.Print("{summary}\n", (summary))
}
