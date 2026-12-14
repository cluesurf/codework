# pragma version ^0.4.0

struct Book:
    title: String[32]
    pages: uint256

@external
@pure
def book_summary() -> String[64]:
    book: Book = Book(title="SICP", pages=657)
    return concat(book.title, " (", uint2str(book.pages), " pages)")
