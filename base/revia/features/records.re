re 0.1 compact
unit @library

type @Book = record {
  title: text.utf8,
  pages: int
}

fn @summary() -> text.utf8 {
  %book = @Book { title: "SICP", pages: 657 }
  return text.format("{} ({} pages)", %book.title, %book.pages)
}
