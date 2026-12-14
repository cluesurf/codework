import fmt;

struct Book {
    title: u8[:],
    pages: i32,
}

fn describe(book: Book) -> u8[>..] {
    return fmt.format("{} ({} pages)", book.title, book.pages);
}

fn main() {
    let book = Book { title: "SICP", pages: 657 };
    print(describe(book)); // SICP (657 pages)
}
