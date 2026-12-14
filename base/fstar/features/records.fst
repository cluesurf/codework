module Records

type book = {
  title : string;
  pages : nat;
}

let format_book (b : book) : string =
  b.title ^ " (" ^ string_of_int b.pages ^ " pages)"

let sicp : book = { title = "SICP"; pages = 657 }
let summary : string = format_book sicp

let verify_book () : Lemma (summary == "SICP (657 pages)") = ()
