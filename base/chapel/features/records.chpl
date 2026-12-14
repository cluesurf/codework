record Book {
  const title: string;
  const pages: int;
}

proc summarize(book: Book): string {
  return book.title + " (" + book.pages: string + " pages)";
}

const sicp = new Book(title = "SICP", pages = 657);
assert(summarize(sicp) == "SICP (657 pages)");
writeln(summarize(sicp));
