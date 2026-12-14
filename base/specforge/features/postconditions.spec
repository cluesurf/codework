spec "absolute-value" {
  version "0.1.0"
}

use "@specforge/formal"

type integer "Signed integer input and output" {
  status verified
}

behavior abs_val "Compute non-negative magnitude of x" {
  status   verified
  contract "ensures result >= 0 && (result == x || result == -x)"
  types    [integer]

  verify unit "abs_val(-7) == 7 and abs_val(4) == 4"
  verify formal "postcondition holds on both negative and non-negative branches"
}
