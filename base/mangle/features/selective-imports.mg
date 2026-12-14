Package main!

Use stats!

# Declare only the needed predicates from stats (omitting stats.abs).
Decl stats.min(A, B, Out) bound [/number, /number, /number].
Decl stats.max(A, B, Out) bound [/number, /number, /number].

lowest(Out) :- stats.min(3, 7, Out).
highest(Out) :- stats.max(3, 7, Out).
