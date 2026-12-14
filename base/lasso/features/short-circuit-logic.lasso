<?lasso
var(probeCount = 0)
define safeDivides(divisor::integer, dividend::integer)::boolean => {
  return #divisor != 0 && (#dividend % #divisor == 0)
}
define probeSideEffect()::boolean => {
  $probeCount += 1
  return true
}

local(divCheck = safeDivides(0, 10))
local(orCheck = true || probeSideEffect())
stdoutnl(array(#divCheck, #orCheck, $probeCount))
?>
