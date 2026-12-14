#include "share/atspre_staload.hats"

typedef book = @{ title= string, pages= int }

fun book_summary (item: book): string = let
  val pages_text = strptr2string (g0int2string (item.pages))
  val left = strptr2string (string0_append (item.title, " ("))
  val middle = strptr2string (string0_append (left, pages_text))
in
  strptr2string (string0_append (middle, " pages)"))
end

implement main0 () = let
  val sicp: book = @{ title= "SICP", pages= 657 }
  val summary = book_summary (sicp)
  val () = assertloc (summary = "SICP (657 pages)")
in
  println! (summary)
end
