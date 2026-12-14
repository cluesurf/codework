// CUE represents decimal literals in base-10 arithmetic, avoiding binary float rounding drift.
sum:     0.1 + 0.2
exactEq: sum == 0.3 // true
total:   19.99 * 3  // 59.97
