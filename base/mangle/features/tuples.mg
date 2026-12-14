Decl pioneer(Pair) bound [fn:Pair(/string, /number)].
pioneer(fn:pair("Ada", 1843)).

pioneer_parts(Name, Year) :-
  pioneer(Pair),
  Name = fn:pair:fst(Pair),
  Year = fn:pair:snd(Pair).
