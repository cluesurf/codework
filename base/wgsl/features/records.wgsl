struct Book {
    titleId: u32,
    pages: u32,
}

fn bookSummaryPages() -> u32 {
    let book = Book(0x53494350u, 657u);
    return book.pages;
}
