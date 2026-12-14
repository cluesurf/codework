module stats

fun min[a, b: Int]: Int {
  a <= b implies a else b
}

fun max[a, b: Int]: Int {
  a >= b implies a else b
}

private fun abs[x: Int]: Int {
  x < 0 implies negate[x] else x
}

// Importers opening stats see min and max while private abs stays hidden
assert minMaxBounds { stats/min[3, 7] = 3 and stats/max[3, 7] = 7 }
check minMaxBounds for 5 Int
