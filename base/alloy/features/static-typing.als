open util/integer

fun lineTotal[unitPrice, quantity: Int]: Int {
  mul[unitPrice, quantity]
}

assert validTotal {
  lineTotal[15, 3] = 45
}

check validTotal for 7 Int
