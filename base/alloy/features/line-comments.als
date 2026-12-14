open util/integer

// Return twice the input integer within the active bitwidth
fun doubleValue[n: Int]: Int {
  mul[2, n] // multiply n by 2
}

pred checkDouble {
  doubleValue[6] = 12
}

run checkDouble for 6 Int
