struct Book {
  title: str;
  pages: num;
}

let book = Book { title: "SICP", pages: 657 };
let summary = "{book.title} ({book.pages} pages)";

assert(summary == "SICP (657 pages)");
