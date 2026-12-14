Decl book(B) bound [fn:Struct(/title: /string, /pages: /number)].

book({ /title: "SICP", /pages: 657 }).

book_summary(Summary) :-
  book(B),
  :match_field(B, /title, Title),
  :match_field(B, /pages, Pages),
  Summary = fn:string:concat(Title, " (", fn:number:to_string(Pages), " pages)").
