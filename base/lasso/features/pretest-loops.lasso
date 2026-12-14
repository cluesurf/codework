<?lasso
define halvings(n::integer)::integer => {
  local(current = #n)
  local(steps = 0)
  while(#current > 1) => {
    #current = #current / 2
    #steps += 1
  }
  return #steps
}

stdoutnl(array(halvings(1), halvings(16)))
?>
