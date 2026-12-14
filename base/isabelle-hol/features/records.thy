theory Records
  imports Main
begin

record book =
  book_title :: string
  book_pages :: nat

fun nat_str :: "nat \<Rightarrow> string" where
  "nat_str n =
    (if n < 10 then [char_of (48 + n)]
     else nat_str (n div 10) @ [char_of (48 + n mod 10)])"

definition format_book :: "book \<Rightarrow> string" where
  "format_book b = book_title b @ '' ('' @ nat_str (book_pages b) @ '' pages)''"

definition sicp :: book where
  "sicp = \<lparr> book_title = ''SICP'', book_pages = 657 \<rparr>"

lemma sicp_summary:
  "format_book sicp = ''SICP (657 pages)''"
  by eval

end
