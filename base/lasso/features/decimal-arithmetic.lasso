<?lasso
define exactAdd(a::decimal, b::decimal)::decimal => {
  return (#a + #b)->round(2)
}

local(sum = exactAdd(0.1, 0.2))
local(total = (19.99 * 3)->round(2))
stdoutnl(array(#sum == 0.3, #total))
?>
