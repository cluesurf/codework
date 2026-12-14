<?lasso
define requireBool(flag::boolean)::boolean => #flag

local(isReady = true)
local(hasError = false)
local(ok = #isReady && !#hasError)
local(bad = !#isReady || #hasError)
// requireBool(1) fails because integer is not accepted as boolean
stdoutnl(array(requireBool(#ok), #bad))
?>
