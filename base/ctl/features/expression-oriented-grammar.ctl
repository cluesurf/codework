-- Every CTL formula is a state expression evaluating directly to true or false
AG (
  (n % 2 = 0 -> label = even) &&
  (n % 2 != 0 -> label = odd)
)
EF (label = even || label = odd)
