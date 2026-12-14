version 1.1

struct Book {
  String title
  Int pages
}

workflow summarize_book {
  Book sicp = object { title: "SICP", pages: 657 }
  output {
    String summary = "~{sicp.title} (~{sicp.pages} pages)"
  }
}
