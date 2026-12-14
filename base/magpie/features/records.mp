module library.book
exports { @summary, @main }
imports { }
digest "0000000000000000"

struct TBook { title: str, pages: i64 }

fn @summary(book: borrow TBook) -> str {
bb0:
  %t: str = getfield { obj=%book, field=title }
  %p: i64 = getfield { obj=%book, field=pages }
  ret str.format { fmt=const.str "{} ({} pages)", a=%t, b=%p }
}

fn @main() -> str {
bb0:
  %sicp: TBook = new TBook { title=const.str "SICP", pages=const.i64 657 }
  %ref: borrow TBook = borrow.shared %sicp
  ret call @summary { book=%ref }
}
