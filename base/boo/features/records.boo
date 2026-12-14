struct Book:
    [Getter(Title)]
    private final _title as string

    [Getter(Pages)]
    private final _pages as int

    def constructor(title as string, pages as int):
        _title = title
        _pages = pages

    def summary() as string:
        return "$(_title) ($(_pages) pages)"

book = Book("SICP", 657)
print(book.summary())  # SICP (657 pages)
