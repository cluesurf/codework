open util/integer

fun computeScaled[a, b, c: Int]: Int {
  mul[add[a, b], c]
}

assert checkScaled {
  computeScaled[3, 4, 5] = 35
}

check checkScaled for 7 Int
