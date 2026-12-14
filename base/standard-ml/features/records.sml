type book = { title : string, pages : int }

fun summarize ({ title, pages } : book) =
  title ^ " (" ^ Int.toString pages ^ " pages)"

val sicp : book = { title = "SICP", pages = 657 }

val () =
  print (summarize sicp ^ "\n")
