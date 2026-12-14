spec "book-record" {
  version "0.1.0"
}

type book "Immutable record with title: string and pages: int" {
  status verified
}

behavior format_book "Format an immutable Book record into a summary string" {
  status   verified
  contract "Book(title: \"SICP\", pages: 657) formats as \"SICP (657 pages)\""
  types    [book]

  verify unit "produces SICP (657 pages)"
}
