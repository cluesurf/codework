type book = { title : string, pages : int }

val sicp : book = { title = "SICP", pages = 657 }

fun summarize ({ title, pages } : book) : string =
  title ^ " (" ^ Int.toString pages ^ " pages)"

val summary = summarize sicp
val checked = (summary = "SICP (657 pages)")
