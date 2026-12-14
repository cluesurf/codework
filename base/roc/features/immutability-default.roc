module [base, next, count]

# Every binding in pure Roc is immutable by default; reassignment is rejected.
base : I64
base = 10

next : I64
next = base + 5

# Stateful increments are expressed through pure immutable folds.
count : I64
count = List.walk([1, 1], 0, |acc, step| acc + step)

expect base == 10
expect next == 15
expect count == 2
