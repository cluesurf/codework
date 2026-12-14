open util/integer

fun parityLabel[n: Int]: String {
  let label = (rem[n, 2] = 0 implies "even" else "odd") |
    label
}

pred showParity {
  parityLabel[4] = "even"
  parityLabel[5] = "odd"
}

run showParity for 5 Int
