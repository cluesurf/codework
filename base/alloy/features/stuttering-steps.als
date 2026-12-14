open util/integer

one sig Machine {
  var count: one Int
}

pred init { Machine.count = 0 }
pred nextStep { Machine.count' = add[Machine.count, 1] }
pred stutter { Machine.count' = Machine.count }

fact behavior {
  init
  always (nextStep or stutter)
}

run { eventually Machine.count = 2 } for 4 Int, 6 steps
