Decl line_total(UnitPrice, Quantity, Total)
  bound [/number, /number, /number].

line_total(UnitPrice, Quantity, Total) :-
  Total = fn:mult(UnitPrice, Quantity).

order_total(Total) :- line_total(15, 3, Total).
