<?lasso
define sumAll(...values)::integer => {
  local(total = 0)
  with item in #values do => {
    #total += #item
  }
  return #total
}

stdoutnl(sumAll(1, 2, 3, 4))
?>
