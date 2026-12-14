function circle_area(Float $radius) >> Float {
  3.141592653589793 * $radius * $radius
}

$area = circle_area(2.5)
$pos_inf = Float('Infinity')
notice("area=${area}, inf=${pos_inf}")
