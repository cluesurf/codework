sig FixedSample {
  small: one Int,
  port: one Int
}

// Scope bitwidth fixes two's-complement integer precision (8 Int => -128..127)
fact bounds {
  all s: FixedSample | s.small = 127 and s.port = 80
}

run {} for 1 FixedSample, 8 Int
