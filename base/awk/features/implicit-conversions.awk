# AWK implicitly coerces values between numbers and strings by operator context.
function walkDistance(distance) {
  return (distance + 0) "m"
}

BEGIN {
  print walkDistance(5)
  print walkDistance("12m")
}
