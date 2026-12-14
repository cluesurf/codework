/ Slash `/` folds any binary verb across an array; `'` maps it across rows.
matrix:(1 2 3; 4 5 6)
rowSums:+/'matrix      / 6 15
total:+/,/matrix       / 21
(rowSums;total)
