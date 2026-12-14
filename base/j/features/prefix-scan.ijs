NB. Prefix scan (\) applies a reduction across every non-empty leading prefix.
running_sums =: +/\ 3 1 4 1 5   NB. 3 4 8 9 14
running_prods =: */\ 1 2 3 4    NB. 1 2 6 24

ok =: (running_sums -: 3 4 8 9 14) *. (running_prods -: 1 2 6 24)
