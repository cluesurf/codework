sig Book {
  title: one String,
  pages: one Int
}

one sig Sicp extends Book {}

fact {
  Sicp.title = "SICP"
  Sicp.pages = 657
}

pred checkBook {
  Sicp.title = "SICP" and Sicp.pages = 657
}

run checkBook for 1, 11 Int
