typeside Ty = literal {
  imports sql
}

schema BookSchema = literal : Ty {
  entities Book
  attributes
    title : Book -> Varchar
    pages : Book -> Integer
    summary : Book -> Varchar
}

instance Library = literal : BookSchema {
  generators b : Book
  equations
    b.title = "SICP"
    b.pages = 657
    b.summary = "SICP (657 pages)"
}
