#let book = (
  title: "SICP",
  pages: 657,
)

#let format-summary(record) = {
  record.title + " (" + str(record.pages) + " pages)"
}

#assert.eq(format-summary(book), "SICP (657 pages)")
