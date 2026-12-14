% Records group named immutable fields with dot-notation field access.
type Book = record(string: title, int: pages);

Book: sicp = (title: "SICP", pages: 657);

function string: format_book(Book: book) =
  "\(book.title) (\(book.pages) pages)";

string: summary = format_book(sicp);
constraint assert(summary == "SICP (657 pages)", "unexpected record summary");

solve satisfy;
output [
  summary, "\n"
];
