NB. Insert (/) folds an operator along rank-1 row cells or across the flattened array.
matrix =: 2 3 $ 1 2 3 4 5 6

row_sums =: +/"1 matrix   NB. 6 15
total_sum =: +/ , matrix  NB. 21

ok =: (row_sums -: 6 15) *. (total_sum = 21)
