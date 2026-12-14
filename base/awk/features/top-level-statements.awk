# AWK executes top-level BEGIN actions directly without a main function or class.
BEGIN {
  total = 6 * 7
  print total
}
