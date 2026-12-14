NB. Tacit 3-verb fork (+/ % #) feeds input to sum and tally, then divides both.
avg =: +/ % #

r1 =: avg 2 4 6 8     NB. 5
r2 =: avg 10 20 30    NB. 20
ok =: (r1 = 5) *. (r2 = 20)
