open util/integer

// Every Alloy fun is purely mathematical with zero I/O or mutation
fun squareSum[a, b: Int]: Int {
  add[mul[a, a], mul[b, b]]
}

assert deterministic {
  squareSum[3, 4] = 25
  all x, y: Int | squareSum[x, y] = squareSum[x, y]
}

check deterministic for 6 Int
