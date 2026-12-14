<?lasso
define sumSlice(values::array)::integer => {
  local(total = 0)
  with v in #values do => { #total += #v }
  return #total
}

local(numbers = array(10, 20, 30))
local(total = sumSlice(#numbers))
#numbers->get(2) = 25
stdoutnl(array(#total, #numbers->get(2)))
?>
