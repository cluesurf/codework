spec "safe-division" {
  version "0.1.0"
}

use "@specforge/formal"

type integer "Signed integer operand" {
  status verified
}

behavior safe_div "Divide a by non-zero divisor b" {
  status   verified
  contract "requires b != 0; returns a / b"
  types    [integer]

  verify unit "guarded call with b != 0 succeeds"
  verify formal "unguarded call with b == 0 violates precondition"
}
