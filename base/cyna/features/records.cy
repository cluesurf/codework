import std.fmt;

struct Book {
    title: string;
    pages: i32;
}

fn format_book(book: &Book): string {
    return std.fmt.format("{} ({} pages)", book.title, book.pages);
}

const sicp = Book{ title: "SICP", pages: 657 };
const summary: string = format_book(&sicp);
