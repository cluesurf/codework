/* Subroutines without PROCEDURE resolve variables in the active caller frame */
scale = 2
say scaled(4)
say with_scale_ten(4)
say scaled(4)
exit 0

scaled:
  parse arg value
  return value * scale

with_scale_ten: procedure
  parse arg value
  scale = 10
  return scaled(value)
