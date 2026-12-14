/* ooREXX invokes named operations in infix position with ~ */
left_three = .Factor~new(3)
left_five = .Factor~new(5)
say left_three~divides(12)
say left_five~divides(12)
exit 0

::class Factor
::method init
  expose divisor
  use strict arg divisor

::method divides
  expose divisor
  use strict arg dividend
  return (dividend // divisor) == 0
