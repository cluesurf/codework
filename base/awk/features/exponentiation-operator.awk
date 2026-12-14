# AWK uses right-associative ^ with higher precedence than unary negation.
BEGIN {
  print 2 ^ 3 ^ 2
  print -2 ^ 2
  print 3 ^ 4
}
