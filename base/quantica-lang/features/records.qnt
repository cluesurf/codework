struct Book {
    title: string,
    pages: int,
}

fn format_book(book: Book) -> string {
    return book.title + " (" + to_string(book.pages) + " pages)";
}

fn main() {
    let classic = Book {
        title: "SICP",
        pages: 657,
    };
    print(format_book(classic));
}
