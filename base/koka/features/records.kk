pub struct book
  title : string
  pages : int

pub fun summarize(item : book) : string
  item.title ++ " (" ++ item.pages.show ++ " pages)"

pub fun main()
  val sicp = Book("SICP", 657)
  println(summarize(sicp))
