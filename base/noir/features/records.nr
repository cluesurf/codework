struct Book {
    title: str<4>,
    pages: u32,
}

fn format_summary(book: Book) -> fmtstr<23, (str<4>, u32)> {
    let title = book.title;
    let pages = book.pages;
    f"{title} ({pages} pages)"
}

#[test]
fn test_records() {
    let book = Book { title: "SICP", pages: 657 };
    assert_eq(book.title, "SICP");
    assert_eq(book.pages, 657);
    println(format_summary(book));
}
