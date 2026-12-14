<?lasso
define loadRaw(flag::boolean) => {
  return #flag ? 21 | 'bad'
}

define doubleCount(n::integer)::integer => {
  return #n * 2
}

// Boundary check accepts 21 and fails if given 'bad'
stdoutnl(doubleCount(loadRaw(true)))
?>
