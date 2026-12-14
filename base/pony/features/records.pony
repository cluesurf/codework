class val Book
  let title: String
  let pages: U32

  new val create(title': String, pages': U32) =>
    title = title'
    pages = pages'

  fun summary(): String =>
    title + " (" + pages.string() + " pages)"

actor Main
  new create(env: Env) =>
    let book = Book("SICP", 657)
    env.out.print(book.summary()) // SICP (657 pages)
