# Return twice the supplied integer value.
export def double [
  n: int # Input integer to multiply by two
]: nothing -> int {
  $n * 2
}

# Running `help double` displays the header comment, parameter note,
# and the `nothing -> int` pipeline type signature.
print (double 6)
