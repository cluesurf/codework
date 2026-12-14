# Interactive Mangle REPL session (`mg`):
#   > x(21).
#   > doubled(Y) :- x(X), Y = fn:mult(X, 2).
#   > ?doubled(Y)
#   doubled(42)

x(21).
doubled(Y) :- x(X), Y = fn:mult(X, 2).
