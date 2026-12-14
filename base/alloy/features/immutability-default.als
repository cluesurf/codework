open util/integer

one sig State {
  base: one Int,
  var counter: one Int
}

fact initAndStep {
  State.base = 10
  State.counter = 0
  always (State.counter < 2 implies State.counter' = add[State.counter, 1] else State.counter' = State.counter)
}

fun nextBase: Int { add[State.base, 5] }

run { nextBase = 15 and eventually State.counter = 2 } for 6 Int, 4 steps
