circleArea() {
  local -F radius=$1
  print -r -- $(( 3.141592653589793 * radius * radius ))
}

float area=$(circleArea 2.5)
float overflow=$(( 1.0e308 * 10.0 ))
float indeterminate=$(( overflow - overflow ))

print -r -- "area=$area inf=$overflow nan=$indeterminate nan_ne_self=$(( indeterminate != indeterminate ))"
