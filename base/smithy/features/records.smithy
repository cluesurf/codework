$version: "2.0"

namespace example.library

structure Book {
    @required
    title: String
    @required
    pages: Integer
}

@examples([
    {
        title: "Format book summary"
        input: { book: { title: "SICP", pages: 657 } }
        output: { summary: "SICP (657 pages)" }
    }
])
operation SummarizeBook {
    input := { @required book: Book }
    output := { @required summary: String }
}
