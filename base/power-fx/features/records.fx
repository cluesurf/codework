// Define an immutable Book record schema and format an instance
Book := Type(
    {
        title: Text,
        pages: Number
    }
);

formatBook(book: Book): Text =
    $"{book.title} ({book.pages} pages)";

sicp = { title: "SICP", pages: 657 };
summary = formatBook(sicp); // "SICP (657 pages)"
