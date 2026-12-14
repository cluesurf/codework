datatype Book = Book(title: string, pages: nat)

function NatToString(n: nat): string
  decreases n
{
  var digits := "0123456789";
  if n < 10 then [digits[n]]
  else NatToString(n / 10) + [digits[n % 10]]
}

function FormatBook(book: Book): string
{
  book.title + " (" + NatToString(book.pages) + " pages)"
}

method Main() {
  var sicp := Book("SICP", 657);
  var summary := FormatBook(sicp);
  assert summary == "SICP (657 pages)";
  print summary, "\n";
}
