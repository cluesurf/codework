# Local variables declared in the parameter list span the entire function body.
function pickLabel(flag,    label) {
  if (flag) {
    label = "ready"
  }
  return label
}

BEGIN {
  print "[" pickLabel(1) "]"
  print "[" pickLabel(0) "]"
}
