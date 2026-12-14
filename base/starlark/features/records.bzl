BOOK = struct(title = "SICP", pages = 657)

def summarize_book(book):
    return "%s (%d pages)" % (book.title, book.pages)

print(summarize_book(BOOK))  # SICP (657 pages)
