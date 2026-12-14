open util/integer

fun safeDiv[a, b: Int]: Int {
  div[a, b]
}

pred guardedCall[a, b, quotient: Int] {
  b != 0 implies quotient = safeDiv[a, b]
}

assert preconditionGuardsDivision {
  all a, b: Int | b != 0 implies safeDiv[a, b] = div[a, b]
}

check preconditionGuardsDivision for 5 Int
