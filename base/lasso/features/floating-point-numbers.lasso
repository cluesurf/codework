<?lasso
define circleArea(radius::decimal)::decimal => {
  return 3.141592653589793 * #radius * #radius
}

local(inf = 1.0 / 0.0)
local(nan = 0.0 / 0.0)
stdoutnl(array(circleArea(2.5), #inf, #nan != #nan))
?>
