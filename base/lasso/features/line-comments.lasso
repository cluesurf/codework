<?lasso
// Double the supplied integer value.
define doubleValue(n::integer)::integer => {
  return 2 * #n // multiply input by 2
}

stdoutnl(doubleValue(21))
?>
