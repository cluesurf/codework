/ Monadic `<` returns the 0-based ascending sort permutation.
scores:30 10 20
names:("C";"A";"B")
order:<scores          / 1 2 0

(order; scores@order; names@order)
