function circleArea(radius) {
  return 3.141592653589793 * radius * radius
}

function isNanValue(value) {
  return (value != value) || (tolower(sprintf("%s", value)) ~ /nan/)
}

BEGIN {
  printf "%.15f\n", circleArea(2.5)
  infinity = exp(1000)
  notANumber = infinity - infinity
  print infinity
  print isNanValue(notANumber) ? "true" : "false"
}
