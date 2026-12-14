Decl word_part(Pos, Word) bound [/number, /string].
word_part(1, "Ada").
word_part(2, "Lovelace").

# Transform pipeline chains aggregation and let stages via |>.
formatted_name(Out) :-
  word_part(_, Word)
  |> do fn:group_by(), let Parts = fn:collect(Word)
  |> let First = fn:list:get(Parts, 0),
     let Second = fn:list:get(Parts, 1),
     let Out = fn:string:concat(First, " ", Second).
