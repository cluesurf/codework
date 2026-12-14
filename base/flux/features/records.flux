import "array"

book = { title: "SICP", pages: 657 }
summary = "${book.title} (${string(v: book.pages)} pages)"

array.from(rows: [{ summary: summary }]) |> yield(name: "book")
