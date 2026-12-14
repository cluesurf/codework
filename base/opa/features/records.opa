type Book = { string title, int pages }

function string describeBook(Book book) {
  "{book.title} ({book.pages} pages)"
}

Book sicp = { title: "SICP", pages: 657 };
println(describeBook(sicp));
