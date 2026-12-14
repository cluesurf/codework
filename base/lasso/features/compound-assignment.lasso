<?lasso
local(callCounter = 0)
define bumpSlot(counts::array, getIndex) => {
  local(idx = #getIndex())
  #counts->get(#idx) += 5
}

local(counts = array(10, 20, 30))
bumpSlot(#counts, { #callCounter += 1; return 2 })
stdoutnl(#counts->get(2))
stdoutnl(#callCounter)
?>
